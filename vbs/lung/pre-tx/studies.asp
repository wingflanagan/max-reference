<%Option Explicit
If Request("process") = 1 Then
	dim fup
    If Request("fup") = 1 Then fup = "&#fup"
	Response.Write "<script language=javascript>" & _
    "function doProcess(){location.replace('studies.asp?ID=" & Request("ID") & "&Referral=" & Request("Referral") & fup & "');}" & _
    "</script>" & _
    "<body onLoad='javascript:doProcess();return false'>" & _
    "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>" & _
    "<img src=..\..\images\wait.gif></p>" & _
    "</body>"
    Response.End
End If%>
<html>
	<head>
		<title>MAX Diagnostic Studies</title>
	</head>
	<body bgcolor=white>
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	<script language="javascript">
	function DropDownChanged(objValue,objId) {
  		if (objValue == "Other") {
    		document.getElementById(objId).style.display = "block";
  		}
  		else {
    		document.getElementById(objId).style.display = "none";
  		}
	}
	function CheckboxChanged(checkbox,objId) {
  		if (checkbox.checked == true) {
    		document.getElementById(objId).style.display = "block";
  		}
  		else {
    		document.getElementById(objId).style.display = "none";
  		}
	}
	</script>
	</head>
	<body bgcolor=white style="font:10pt Arial">
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim conn_max
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim FullAccess,Job,annualComDt,comment,row,sflipids
					Dim conn_mind,conn_mindh,rs,rs1,MRN,study,studySel,studyId,chg,cnt,val,lab,psaResult,psaDate,renal,quanResult,quanDate,lastVisitDt,fupId,newFupId,htm,chk,dueDt,studyDue,reviewDt,dueWeeks,dueMonths,dueDate
		            chk = " checked"
					Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.CommandTimeout = 0

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					conn_mindh.CommandTimeout = 0

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = conn_max
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					MRN = "U"&Replace(objRS2("HospitalNum"),"-","")
					%>
					<table width=650 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple;font-weight:bold">
						<tr>
						<td width="40%"><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%>&nbsp;&nbsp;&nbsp;U<%=Replace(objRS2("HospitalNum"),"-","")%></td>
						<td align="center" width="20%"><%=objRS2("PatientType")%></td>
						<td align="center" width="20%">DOB <%=objRS2("DOB")%></td>
						<td align="right" width="20%"><input type=button value=Print onclick='window.print();'></input></td>
						</tr>
						<tr><td colspan=4><hr noshade></td></tr>
					</table><br>
				<%'Verify user access rights
					Set rs = conn_max.Execute("SELECT LungFullAccess FROM Users WHERE UserLogin = '" & Session("user_id") & "'")
					FullAccess= rs("LungFullAccess")
					rs.Close
					Set rs=Nothing
					Set rs = conn_max.Execute("SELECT Job FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
					If Not rs.EOF Then Job = rs(0)
					rs.Close
					Set rs = Nothing
					adCmdText = 1

					studySel ="SELECT a.StudyID,a.Study,a.Other,a.OtherCatg,a.StudyDate,FUDue=isnull(a.FUDue,0),StudyNeeded=isnull(a.StudyNeeded,0)" & _
					",LocationLocal=isnull(a.LocationLocal,0),LocalProvID=isnull(a.LocalProvID,0),TxXfer=isnull(a.TxXfer,0),Nextfu=isnull(a.Nextfu,0)" & _
					",Findings=isnull(a.Findings,''),Comments=isnull(a.Comments,''),UpdUser,UpdDate" & _
					" FROM LungAdditionalStudies a,LungStudy b" & _
					" WHERE a.ReferralID = " & Request.QueryString("Referral") & _
					" AND (a.StudyNeeded = 1 OR a.LocationLocal = 1 OR a.Nextfu = 1 OR a.StudyDate is not null OR Len(a.Findings) > 0 OR Len(a.Comments) > 0)" & _
					" AND a.Study = b.Study" & _
					" ORDER BY Replace(a.Study,'Other','zzOther'),a.StudyDate desc"

			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" Then

			If Request.Form("Action") = "Update" Then

					Set rs = conn_max.Execute(studySel)
					Do While Not rs.EOF
					  studyId = rs("StudyID")
					  If Len(Request.Form("txtStudy"&studyId)) = 0 Then
					    conn_max.Execute("INSERT INTO LungAdditionalStudiesDel SELECT * FROM LungAdditionalStudies WHERE ReferralID = " & Request.QueryString("Referral") & " AND StudyID = " & studyId)
					    conn_max.Execute("DELETE FROM LungAdditionalStudies WHERE ReferralID = " & Request.QueryString("Referral") & " AND StudyID = " & studyId)
						If Request.Form("txtTxXfer"&studyId) = 1 Then conn_max.Execute("DELETE FROM LungReminders WHERE PatientID = " & Request.QueryString("ID") & " And StudyID = " & studyId)
					  Else
					    chg = False
						strSQL = "UPDATE LungAdditionalStudies SET "
						strSQL = strSQL & "Study = '"& Request.Form("txtStudy"&studyId)&"'"
						If Request.Form("txtStudy"&studyId) <> Request.Form("oldStudy"&studyId) Then chg = True

						If Request.Form("txtStudy"&studyId) = "Other" And Len(Trim(Request.Form("txtOther"&studyId))) > 0 Then
							strSQL = strSQL & ",Other = '" & newstr(Request.Form("txtOther"&studyId)) & "'"
							strSQL = strSQL & ",OtherCatg = '" & newstr(Request.Form("txtOtherCatg"&studyId)) & "'"
						Else
							strSQL = strSQL & ",Other = Null"
							strSQL = strSQL & ",OtherCatg = Null"
						End If
						If Request.Form("txtOther"&studyId) <> Request.Form("oldOther"&studyId) Then chg = True
						If Request.Form("txtOtherCatg"&studyId) <> Request.Form("oldOtherCatg"&studyId) Then chg = True

						If Len(Request.Form("txtDate"&studyId)) = 0 Then
							strSQL = strSQL & ",StudyDate = Null"
						Else
							strSQL = strSQL & ",StudyDate = '" & Request.Form("txtDate"&studyId) & "'"
						End If
						If Request.Form("txtDate"&studyId) <> Request.Form("oldDate"&studyId) Then chg = True
						If Len(Request.Form("txtFUDue"&studyId)) > 0 Then
							strSQL = strSQL & ",FUDue = " & Request.Form("txtFUDue"&studyId)
						Else
							strSQL = strSQL & ",FUDue = 0"
						End If
						If Request.Form("txtFUDue"&studyId) <> Request.Form("oldFUDue"&studyId) Then chg = True
						If Request.Form("txtStudyNeeded"&studyId) = 1 Then
							strSQL = strSQL & ",StudyNeeded = 1 "
							If Not Request.Form("oldStudyNeeded"&studyId) Then chg = True
						Else
							strSQL = strSQL & ",StudyNeeded = 0 "
							If Request.Form("oldStudyNeeded"&studyId) Then chg = True
						End If
						If Request.Form("txtLocationLocal"&studyId) = 1 Then
							strSQL = strSQL & ",LocationLocal = 1 "
							If Not Request.Form("oldLocationLocal"&studyId) Then chg = True
						Else
							strSQL = strSQL & ",LocationLocal = 0 "
							If Request.Form("oldLocationLocal"&studyId) Then chg = True
						End If
						If Len(Request.Form("txtLocalProvID"&studyId)) > 0 Then
							strSQL = strSQL & ",LocalProvID = " & Request.Form("txtLocalProvID"&studyId)
						Else
							strSQL = strSQL & ",LocalProvID = null "
						End If
						If Request.Form("txtLocalProvID"&studyId) <> Request.Form("oldLocalProvID"&studyId) Then chg = True

						If Request.Form("txtNextfu"&studyId) = 1 Then
							strSQL = strSQL & ",Nextfu = 1 "
							If Not Request.Form("oldNextfu"&studyId) Then chg = True
						Else
							strSQL = strSQL & ",Nextfu = 0 "
							If Request.Form("oldNextfu"&studyId) Then chg = True
						End If
						If Request.Form("txtTxXfer"&studyId) = 1 Then
							strSQL = strSQL & ",TxXfer = 1 "
							If Not Request.Form("oldTxXfer"&studyId) Then chg = True
						Else
							strSQL = strSQL & ",TxXfer = 0 "
							If Request.Form("oldTxXfer"&studyId) Then chg = True
						End If
						strSQL = strSQL & ",Findings = '"& Cstr(newstr(Request.Form("txtFindings"&studyId)))&"'"
						If Request.Form("txtFindings"&studyId) <> Request.Form("oldFindings"&studyId) Then chg = True
						strSQL = strSQL & ",Comments = '"& Cstr(newstr(Request.Form("txtComments"&studyId)))&"'"
						If Request.Form("txtComments"&studyId) <> Request.Form("oldComments"&studyId) Then chg = True
						If chg Then strSQL = strSQL & ",UpdDate = '" & Now() & "',UpdUser = '" & Session("user_id") & "'"
						strSQL = strSQL & " Where StudyID = " & studyId
						conn_max.Execute(strSQL)

						If Request.Form("txtTxXfer"&studyId) = 1 Then
							If Request.Form("txtStudy"&studyId) = "Other" Then
								If Len(Request.Form("txtOther"&studyId)) > 0 Then
									study = newstr(Request.Form("txtOther"&studyId)) & ": "
								Else
									study = ""
								End If
							Else
								study = Request.Form("txtStudy"&studyId) & ": "
							End If
							Set rs1 = conn_max.Execute("SELECT * FROM LungReminders" & _
							" WHERE PatientID = " & Request.QueryString("ID") & _
							" AND StudyID = " & studyId)
							If rs1.EOF Then
								conn_max.Execute("INSERT INTO LungReminders (PatientID,ReminderDate,Reminder,StudyID)" & _
								" VALUES (" & Request.QueryString("ID") & ",'" & Request.Form("txtDate"&studyId) & "','" & study & newstr(Request.Form("txtComments"&studyId)) & "'," & studyId & ")")
							Else
								conn_max.Execute("UPDATE LungReminders" & _
								" SET ReminderDate = '" & Request.Form("txtDate"&studyId) & "'" & _
								",Reminder = '" & study & newstr(Request.Form("txtComments"&studyId)) & "'" & _
								" WHERE PatientID = " & Request.QueryString("ID") & _
								" AND StudyID = " & studyId)
							End If
							rs1.Close
							Set rs1 = Nothing
						End If
					  End If
					  rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing

					If Len(Request.Form("txtNewStudy")) > 0 Then
						strInsert = "Insert into LungAdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStudy"))&"' "

						strInsert = strInsert & ", Other"
						strValues = strValues &",'" & Cstr(Request.Form("txtNewOther"))&"' "
						strInsert = strInsert & ", OtherCatg"
						strValues = strValues &",'" & Cstr(Request.Form("txtNewOtherCatg"))&"' "

						strInsert = strInsert & ", StudyDate"

						If Len(Request.Form("txtNewDate")) = 0 Then
							strValues = strValues &",Null "
						Else
							strValues = strValues &",'" & Request.Form("txtNewDate")&"' "
						End If

						strInsert = strInsert & ", Findings"
						strValues = strValues &",'" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						If Len(Request.Form("txtNewFUDue")) > 0 Then
						    strInsert = strInsert & ", FUDue"
						    strValues = strValues & "," & Request.Form("txtNewFUDue")
						End If
						If Request.Form("txtNewStudyNeeded")=1 Then
							strInsert = strInsert & ", StudyNeeded"
							strValues = strValues &", '1' "
						End If
						If Request.Form("txtNewLocationLocal")=1 Then
							strInsert = strInsert & ", LocationLocal"
							strValues = strValues &", '1' "
						End If
						If Len(Request.Form("txtNewLocalProvID")) > 0 Then
						    strInsert = strInsert & ", LocalProvID"
						    strValues = strValues & "," & Request.Form("txtNewLocalProvID")
						End If
						If Request.Form("txtNewNextfu")=1 Then
							strInsert = strInsert & ", Nextfu"
							strValues = strValues &", '1' "
						End If
						If Request.Form("txtNewTxXfer")=1 Then
							strInsert = strInsert & ", TxXfer"
							strValues = strValues &", '1' "
						End If
						strInsert = strInsert & ", UpdDate"
						strValues = strValues &", '" & Now() & "'"
						strInsert = strInsert & ", UpdUser"
						strValues = strValues &", '" & Session("user_id") & "'"
						conn_max.Execute(strInsert &") "& strValues &")")

						If Request.Form("txtNewTxXfer") = 1 And Len(Request.Form("txtNewDate")) > 0 Then
							Set rs = conn_max.Execute("SELECT MAX(StudyID) FROM LungAdditionalStudies" & _
							" WHERE ReferralID = " & Request.QueryString("Referral") & _
							" AND StudyDate = '" & Request.Form("txtNewDate") & "'" & _
							" AND Study = '" & Request.Form("txtNewStudy") & "'")
							studyId = rs(0)
							rs.Close
							Set rs = Nothing
							If Request.Form("txtNewStudy") = "Other" Then
								If Len(Request.Form("txtNewOther")) > 0 Then
									study = newstr(Request.Form("txtNewOther"))
								Else
									study = "Other"
								End If
							Else
								study = Request.Form("txtNewStudy")
							End If
							conn_max.Execute("INSERT INTO LungReminders (PatientID,ReminderDate,Reminder,StudyID)" & _
							" VALUES (" & Request.QueryString("ID") & ",'" & Request.Form("txtNewDate") & "','" & study & ": " & newstr(Request.Form("txtNewComments")) & "'," & studyId & ")")
						End If
					End If
					Set rs = conn_max.Execute("SELECT PatientID FROM PreTxLungClinical WHERE ReferralID = " & Request.QueryString("Referral"))
					If rs.EOF Then conn_max.Execute("INSERT INTO PreTxLungClinical (PatientID,ReferralID) VALUES (" & Request.QueryString("ID") & "," & Request.QueryString("Referral") & ")")
					rs.Close
					Set rs = Nothing

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					If Len(Request.Form("txtLCathDate"))=0 Then
							strSQL = strSQL & ", LCathDate = Null"
					Else
							strSQL = strSQL & ", LCathDate = '"& Cstr(Request.Form("txtLCathDate"))&"'"
					End If
					strSQL = strSQL & ", LVEF = '" &Cstr(newstr(Request.Form("txtLVEF"))) & "'"
					strSQL = strSQL & ", LMain = '" &Cstr(newstr(Request.Form("txtLMain"))) & "'"
					strSQL = strSQL & ", LMainPercent = '" &Cstr(newstr(Request.Form("txtLMainPercent"))) & "'"
					strSQL = strSQL & ", CircPercent = '" &Cstr(newstr(Request.Form("txtCircPercent"))) & "'"
					strSQL = strSQL & ", Circ = '" &Cstr(newstr(Request.Form("txtCirc"))) & "'"
					strSQL = strSQL & ", LAD = '" &Cstr(newstr(Request.Form("txtLAD"))) & "'"
					strSQL = strSQL & ", LADPercent = '" &Cstr(newstr(Request.Form("txtLADPercent"))) & "'"
					strSQL = strSQL & ", RI = '" &Cstr(newstr(Request.Form("txtRI"))) & "'"
					strSQL = strSQL & ", RIPercent = '" &Cstr(newstr(Request.Form("txtRIPercent"))) & "'"
					strSQL = strSQL & ", RCA = '" &Cstr(newstr(Request.Form("txtRCA"))) & "'"
					strSQL = strSQL & ", RCAPercent = '" &Cstr(newstr(Request.Form("txtRCAPercent"))) & "'"
					strSQL = strSQL & ", OM1 = '" &Cstr(newstr(Request.Form("txtOM1"))) & "'"
					strSQL = strSQL & ", OM1Percent = '" &Cstr(newstr(Request.Form("txtOM1Percent"))) & "'"
					strSQL = strSQL & ", OM2 = '" &Cstr(newstr(Request.Form("txtOM2"))) & "'"
					strSQL = strSQL & ", OM2Percent = '" &Cstr(newstr(Request.Form("txtOM2Percent"))) & "'"
					strSQL = strSQL & ", D1 = '" &Cstr(newstr(Request.Form("txtD1"))) & "'"
					strSQL = strSQL & ", D1Percent = '" &Cstr(newstr(Request.Form("txtD1Percent"))) & "'"
					strSQL = strSQL & ", D2 = '" &Cstr(newstr(Request.Form("txtD2"))) & "'"
					strSQL = strSQL & ", D2Percent = '" &Cstr(newstr(Request.Form("txtD2Percent"))) & "'"
					strSQL = strSQL & ", LCathFinding = '" &Cstr(newstr(Request.Form("txtLCathFinding"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LungRcath where (ReferralID =" & Request.QueryString("Referral")&")", conn_max, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LungRcath SET "

						'Add the value to the SQL string
						strSQL = strSQL & " RCathDate = '"& Cstr(Request.Form("txtRCathDate"&objRS1("RCathID")))&"'"

						strSQL = strSQL & ", RVEF = '"& Cstr(Request.Form("txtRVEF"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PASys = '"& Cstr(newstr(Request.Form("txtPASys"&objRS1("RCathID"))))&"'"
						strSQL = strSQL & ", InotropVasodilYN = '"& Cstr(Request.Form("txtInotropVasodilYN"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", InotropVasodil = '"& Cstr(Request.Form("txtInotropVasodil"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PADia = '"& Cstr(Request.Form("txtPADia"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PAMean = '"& Cstr(Request.Form("txtPAMean"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PCWMean = '"& Cstr(Request.Form("txtPCWMean"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", CO = '"& Cstr(Request.Form("txtCO"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", CI = '"& Cstr(Request.Form("txtCI"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", CVP = '"& Cstr(Request.Form("txtCVP"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", MAP = '"& Cstr(Request.Form("txtMAP"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", RA = '"& Cstr(Request.Form("txtRA"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PVR = '"& Cstr(Request.Form("txtPVR"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", SVR = '"& Cstr(Request.Form("txtSVR"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", RCathComment = '"& Cstr(Request.Form("txtRCathComment"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", TricuspidRegurg = '"& Cstr(Request.Form("txtTricuspidRegurg"&objRS1("RCathID")))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (RCathID =" & objRS1("RCathID")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = conn_max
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


					If Len(Request.Form("txtNewRCathDate"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into LungRCath (ReferralID, RCathDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewRCathDate"))&"' "

						strInsert = strInsert & ", RVEF"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRVEF"))&"' "
						strInsert = strInsert & ", PASys"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPASys")))&"' "
						strInsert = strInsert & ", InotropVasodilYN"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewInotropVasodilYN"))&"' "
						strInsert = strInsert & ", InotropVasodil"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewInotropVasodil"))&"' "
						strInsert = strInsert & ", PADia"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPADia"))&"' "
						strInsert = strInsert & ", PAMean"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPAMean"))&"' "
						strInsert = strInsert & ", PCWMean"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPCWMean"))&"' "
						strInsert = strInsert & ", CO"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCO"))&"' "
						strInsert = strInsert & ", CI"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCI"))&"' "
						strInsert = strInsert & ", CVP"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCVP"))&"' "
						strInsert = strInsert & ", MAP"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewMAP"))&"' "
						strInsert = strInsert & ", RA"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRA"))&"' "
						strInsert = strInsert & ", PVR"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPVR"))&"' "
						strInsert = strInsert & ", SVR"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSVR"))&"' "
						strInsert = strInsert & ", RCathComment"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRCathComment"))&"' "
						strInsert = strInsert & ", TricuspidRegurg"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTricuspidRegurg"))&"' "

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If
					Response.Redirect "studies.asp?process=1&ID=" & Request("ID") & "&Referral=" & Request("Referral")
				End If

					conn_max.Execute("DELETE FROM LungRcath WHERE ReferralID = " & Request.QueryString("Referral") & " and RCathDate = ''")

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = "qLungPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from LungRCath Where ReferralID ="&Request.QueryString ("Referral")&" order by RCathDate desc", conn_max,1,3
					%>
					<form action="studies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post>
					<input type="hidden" name="Action" value="Update">
					<b>Left Heart Cath</b>
					<table border=0 cellpadding=1 cellspacing=0 style="font:8pt Arial">
						<tr><td colspan=4><hr></td></tr>
						<tr>
							<td align="right">Date<font color="Red">*</font>:</td>
							<td><input style="font:8pt Arial" type=text onBlur="validate_date(this,'Study Date')" name="txtLCathDate" size=10 value="<%=objRS("LCathDate")%>"></td>
						</tr>
						<tr>
							<td align="right">L Main:</td>
							<td ><Select style="font:8pt Arial" name="txtLMain" >
									<Option <%if objRS("LMain")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("LMain")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("LMain")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("LMain")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("LMain")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("LMain")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtLMainPercent" maxlength=10 size=3 value="<%=objRS("LMainPercent")%>">%</td>
							<td align="right" width=60>LVEF:</td>
							<td><input style="font:8pt Arial" type=text name="txtLVEF" maxlength=10 size=3 value="<%=objRS("LVEF")%>">%</td>
						</tr>
						<tr>
							<td align="right">LAD:</td>
							<td ><Select style="font:8pt Arial" name="txtLAD" >
									<Option <%if objRS("LAD")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("LAD")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("LAD")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("LAD")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("LAD")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("LAD")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtLADPercent" maxlength=10 size=3 value="<%=objRS("LADPercent")%>">%</td>
							<td align="right">Circ:</td>
							<td ><Select style="font:8pt Arial" name="txtCirc" >
									<Option <%if objRS("Circ")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("Circ")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("Circ")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("Circ")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("Circ")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("Circ")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtCircPercent" maxlength=10 size=3 value="<%=objRS("CircPercent")%>">%</td>
						</tr>
						<tr>
							<td align="right">Ramus Intermedius:</td>
							<td><Select style="font:8pt Arial" name="txtRI" >
									<Option <%if objRS("RI")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("RI")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("RI")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("RI")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("RI")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("RI")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtRIPercent" maxlength=10 size=3 value="<%=objRS("RIPercent")%>">%</td>
							<td align="right">RCA:</td>
							<td ><Select style="font:8pt Arial" name="txtRCA" >
									<Option <%if objRS("RCA")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("RCA")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("RCA")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("RCA")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("RCA")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("RCA")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtRCAPercent" maxlength=10 size=3 value="<%=objRS("RCAPercent")%>">%</td>
						</tr>
						<tr>
							<td align="right">OM1:</td>
							<td ><Select style="font:8pt Arial" name="txtOM1" >
									<Option <%if objRS("OM1")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("OM1")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("OM1")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("OM1")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("OM1")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("OM1")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtOM1Percent" maxlength=10 size=3 value="<%=objRS("OM1Percent")%>">%</td>
							<td align="right">OM2:</td>
							<td ><Select style="font:8pt Arial" name="txtOM2" >
									<Option <%if objRS("OM2")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("OM2")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("OM2")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("OM2")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("OM2")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("OM2")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtOM2Percent" maxlength=10 size=3 value="<%=objRS("OM2Percent")%>">%</td>
						</tr>
						<tr>
							<td align="right">D1:</td>
							<td ><Select style="font:8pt Arial" name="txtD1" >
									<Option <%if objRS("D1")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("D1")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("D1")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("D1")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("D1")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("D1")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtD1Percent" maxlength=10 size=3 value="<%=objRS("D1Percent")%>">%</td>
							<td align="right">D2:</td>
							<td ><Select style="font:8pt Arial" name="txtD2" >
									<Option <%if objRS("D2")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("D2")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("D2")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("D2")="Moderate luminal irregularities" Then Response.Write "Selected"%>>Moderate luminal irregularities
									<Option <%if objRS("D2")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									<Option <%if objRS("D2")="Tortuous vessel" Then Response.Write "Selected"%>>Tortuous vessel
									</Select><input style="font:8pt Arial" type=text name="txtD2Percent" maxlength=10 size=3 value="<%=objRS("D2Percent")%>">%</td>
						</tr>
						<tr valign=top>
							<td align="right">Findings:</td>
							<td colspan="3"><textarea style="font:8pt Arial" rows=10 cols=80 name=txtLCathFinding><%=objRS("LCathFinding")%></textarea></td>
						</tr>
						</table><br>
						<b>Right Heart Cath</b>
						<table border=1 cellpadding=1 cellspacing=0 style="font:8pt Arial">
						<tr><td bgcolor="#dbdbdb" align="center">Cath Date </font><font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center">RVEF</td>
								<td bgcolor="#dbdbdb" align="center">PA(sys)</td>
								<td bgcolor="#dbdbdb" align="center">PA(dia)</td>
								<td bgcolor="#dbdbdb" align="center">PA(mean)</td>
								<td bgcolor="#dbdbdb" align="center">PCW(mean)</td>
								<td bgcolor="#dbdbdb" align="center">CO</td>
								<td bgcolor="#dbdbdb" align="center">Inotropes/Vasodilators</td>
								<td bgcolor="#dbdbdb" align="center">CI</td>
								<td bgcolor="#dbdbdb" align="center">CVP</td>
								<td bgcolor="#dbdbdb" align="center">MAP</td>
								<td bgcolor="#dbdbdb" align="center">RA</td>
								<td bgcolor="#dbdbdb" align="center">SVR</td>
								<td bgcolor="#dbdbdb" align="center">PVR</td>
								<td bgcolor="#dbdbdb" align="center">Tricuspid Regurg</td>
								<td bgcolor="#dbdbdb" align="center">Comments</td>

						</tr>
						<tr><td align="center"><input type=text style="font:8pt Arial"  name=txtNewRCathDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
							<td><input type=text style="font:8pt Arial" name="txtNewRVEF" maxlength=10 size=3 >%</td>
							<td><input type=text style="font:8pt Arial" name="txtNewPASys" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" name="txtNewPADia" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" name="txtNewPAMean" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" name="txtNewPCWMean" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" name="txtNewCO" maxlength=10 size=3 >L/min</td>
							<td><input type=radio style="font:8pt Arial"  name=txtNewInotropVasodilYN value="Yes" > Yes
								<input type=radio style="font:8pt Arial"  name=txtNewInotropVasodilYN value="No" > No
								<input type=text style="font:8pt Arial" name=txtNewInotropVasodil maxlength=50 size=14></td>
							<td><input type=text style="font:8pt Arial" name="txtNewCI" maxlength=10 size=3 >L/min/m2</td>
							<td><input type=text style="font:8pt Arial" name="txtNewCVP" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" name="txtNewMAP" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" name="txtNewRA" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" name="txtNewSVR" maxlength=10 size=3 ></td>
							<td><input type=text style="font:8pt Arial" name="txtNewPVR" maxlength=10 size=3 ></td>
							<td><Select name="txtNewTricuspidRegurg" style="font:8pt Arial" >
											<Option>
											<Option>1+
											<Option >2+
											<Option >3+
											</Select></td>
							<td><textarea style="font:8pt Arial" rows=2 cols=20 name="txtNewRCathComment"></textarea></td>

						</tr>
						<%Do While not objRS1.EOF%>
						<tr><td align="center"><input type=text style="font:8pt Arial" value="<%=objRS1("RCathDate")%>" name="txtRCathDate<%=objRS1("RCathID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("RVEF")%>" name="txtRVEF<%=objRS1("RCathID")%>" maxlength=10 size=3 >%</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("PASys")%>" name="txtPASys<%=objRS1("RCathID")%>"  maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("PADia")%>" name="txtPADia<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("PAMean")%>" name="txtPAMean<%=objRS1("RCathID")%>"  maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("PCWMean")%>" name="txtPCWMean<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("CO")%>" name="txtCO<%=objRS1("RCathID")%>" maxlength=10 size=3 >L/min</td>
							<td><input type=radio style="font:8pt Arial"  name="txtInotropVasodilYN<%=objRS1("RCathID")%>" value="Yes" <%If objRS1("InotropVasodilYN")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio style="font:8pt Arial"  name="txtInotropVasodilYN<%=objRS1("RCathID")%>" value="No" <%If objRS1("InotropVasodilYN")="No" Then Response.Write "CHECKED"%>> No
								<input type=text style="font:8pt Arial" value="<%=objRS1("InotropVasodil")%>"  name="txtInotropVasodil<%=objRS1("RCathID")%>" maxlength=50 size=14 ></td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("CI")%>" name="txtCI<%=objRS1("RCathID")%>" maxlength=10 size=3 >L/min/m2</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("CVP")%>" name="txtCVP<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("MAP")%>" name="txtMAP<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("RA")%>" name="txtRA<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("SVR")%>" name="txtSVR<%=objRS1("RCathID")%>" maxlength=10 size=3 ></td>
							<td><input type=text style="font:8pt Arial" value="<%=objRS1("PVR")%>" name="txtPVR<%=objRS1("RCathID")%>" maxlength=10 size=3 ></td>
							<td><Select name="txtTricuspidRegurg<%=objRS1("RCathID")%>" style="font:8pt Arial" >
											<Option <%if objRS1("TricuspidRegurg")="" Then Response.Write "Selected"%>>
											<Option <%if objRS1("TricuspidRegurg")="1+" Then Response.Write "Selected"%>>1+
											<Option <%if objRS1("TricuspidRegurg")="2+" Then Response.Write "Selected"%>>2+
											<Option <%if objRS1("TricuspidRegurg")="3+" Then Response.Write "Selected"%>>3+
											</Select></td>
							<td><textarea style="font:8pt Arial" rows=2 cols=20 name="txtRCathComment<%=objRS1("RCathID")%>" ><%=objRS1("RCathComment")%></textarea></td>
						</tr>
						<%objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					</table>
					<%If FullAccess Then%>
						<input type=submit name=btnSubmit value="Save">
						<Input Type="reset" Value="Reset">
					<%End If
					Response.Write "<p/><b>Diagnostic Studies</b>"
					Set objRS1 = conn_max.Execute("SELECT DateAdd(yy,1,Expr1) FROM max_adm.qLungLastCommittee WHERE ReferralID = " & Request.QueryString("Referral"))
					If Not objRS1.EOF Then
						annualComDt = objRS1(0)
						Response.Write "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Annual Committee Review " & DatePart("m",annualComDt) & "/" & DatePart("yyyy",annualComDt)
					End If
					objRS1.Close
					Set objRS1 = Nothing%>
						<table border=1 cellpadding=1 cellspacing=0 style="font:8pt Arial">
							<tr bgcolor="#dbdbdb">
								<td align=center>Study</td>
								<td align=center>Date</td>
								<td align=center>Findings</td>
								<td align=center>Comments</td>
								<td align=center>Due for<br>Pre-Tx F/U<br>Months</td>
								<td align=center>Due Prior to<br>Pre-Tx F/U<br>Local</td>
								<td align=center>Due Prior to<br>Pre-Tx F/U<br>UW</td>
								<td align=center>At Next<br>Pre-Tx F/U</td>
								<td align=center>Xfer to<br>Post-Tx<br>Reminders</td>
								<td align=center>Documents</td>
							</tr>
							<tr valign=top bgcolor=#E0FFFF>
								<td><Select style="font:8pt Arial" name=txtNewStudy onchange="DropDownChanged(this.value,'other')">
								<Option>
								<%Set rs = conn_max.Execute("SELECT * FROM LungStudy ORDER BY Replace(Study,'Other','zzOther')")
								Do While Not rs.EOF
									Response.Write "<Option value='"&rs(0)&"'>"&rs(0)&"</Option>"
									rs.MoveNext
								Loop
								rs.Close
								Set rs = Nothing%>
								</Select><br>
								<div id='other' style='display:none'>
								Study: <input style="font:8pt Arial" type=text name="txtNewOther" maxlength=50 size=35><br>
								Category: <Select style="font:8pt Arial" name="txtNewOtherCatg">
								<Option></Option>
								<%Set rs1 = conn_max.Execute("SELECT distinct Catg,catSeq FROM LungStudy WHERE catSeq is not null ORDER BY catSeq")
								Do While Not rs1.EOF
									Response.Write "<Option value='"&rs1(0)&"'>"&rs1(0)&"</Option>"
									rs1.MoveNext
								Loop
								rs1.Close
								Set rs1 = Nothing%>
								</Select></div></td>
								<td><input style="font:8pt Arial" type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
								<td><textarea style="font:8pt Arial" rows=4 cols=60 name=txtNewFindings></textarea></td>
								<td><textarea style="font:8pt Arial" rows=4 cols=50 name=txtNewComments></textarea></td>
								<td align="center"><input type=text name=txtNewFUDue size=2 maxlength=3 onkeyup="this.value=this.value.replace(/\D/g,'')"></td>
								<td align="center" nowrap><input style="font:8pt Arial" type=checkbox name=txtNewLocationLocal value=1 onchange="CheckboxChanged(this,'SelectProvMsg')">
								<span id="SelectProvMsg" style="display:none;font:8pt Arial;color:purple;font-weight:bold">Select Local Provider:</span>
								<select style="font:8pt Arial" name=txtNewLocalProvID>
								<option></option>
								<%Set rs1 = conn_max.Execute("EXEC qProviders @ID=" & Request.QueryString("ID"))
								Do While Not rs1.EOF%>
								    <option value="<%=rs1("PhysicianID")%>"><%=rs1("LName")%>, <%=rs1("FName")%></option>
									<%rs1.MoveNext
								Loop
								rs1.Close
								Set rs1 = Nothing%>
								</select></td>
								<td align="center"><input style="font:8pt Arial" type=checkbox name=txtNewStudyNeeded value=1></td>
								<td align="center"><input style="font:8pt Arial" type=checkbox name=txtNewNextfu value=1></td>
								<td align="center"><input style="font:8pt Arial" type=checkbox name=txtNewTxXfer value=1></td>
								<td>&nbsp;</td>
							</tr>
							<%
							cnt = 0
							lab = Split(getLab("APOB",0),"|")
							For Each val in lab
							  	If cnt = 0 Then
							  		sflipids = "APO B: " & Trim(val)
							  	Else
							  		sflipids = sflipids & " (" & val & ")"
							  	End If
							  	cnt = cnt + 1
							Next
							cnt = 0
							lab = Split(getLab("APOA1,RAPOA1,RAPOA2,RRSUL1",0),"|")
							For Each val in lab
							  	If cnt = 0 Then
							  		If Len(sflipids) > 0 Then sflipids = sflipids & vbcrlf
							  		sflipids = sflipids & "Lipoprotein A: " & Trim(val)
							  	Else
							  		sflipids = sflipids & " (" & val & ")"
							  	End If
							  	cnt = cnt + 1
							Next
							cnt = 0
							lab = Split(getLab("LDL,RLLDLC",0),"|")
							For Each val in lab
							  	If cnt = 0 Then
							  		If Len(sflipids) > 0 Then sflipids = sflipids & vbcrlf
							  		sflipids = sflipids & "D LDL: " & Trim(val)
							  	Else
							  		sflipids = sflipids & " (" & val & ")"
							  	End If
							  	cnt = cnt + 1
							Next
							'conn_max.Execute("UPDATE LungAdditionalStudies SET" & _
							'" Findings = '" & Replace(sflipids,"'","''") & "'" & _
							'" WHERE ReferralID = " & Request.QueryString("Referral") & " AND Study = 'Special Fasting Lipids'")
							cnt = 0
							lab = Split(getLab("GFRA,GFRB,EGFRC",48),"|")
							For Each val in lab
							  	If cnt = 0 Then
							  		renal = "eGFR: " & Trim(val)
							  	Else
							  		renal = renal & " (" & val & ")"
							  	End If
							  	cnt = cnt + 1
							Next
							cnt = 0
							lab = Split(getLab("UTPQL",85),"|")
							For Each val in lab
							  	If cnt = 0 Then
							  		If Len(renal) > 0 Then renal = renal & vbcrlf
							  		renal = renal & "Urine Protein: " & Trim(val)
							  	Else
							  		renal = renal & " (" & val & ")"
							  	End If
							  	cnt = cnt + 1
							Next
							conn_max.Execute("UPDATE LungAdditionalStudies SET" & _
							" Findings = '" & Replace(renal,"'","''") & "'" & _
							" WHERE ReferralID = " & Request.QueryString("Referral") & " AND Study = 'Renal Screening'")
							If objRS2("Gender") = "M" Then
								cnt = 0
								lab = Split(getLab("PSA,PSASCR",162),"|")
								For Each val in lab
							  		If cnt = 0 Then
							  			psaResult = Trim(val)
							  		Else
							  			psaDate = FormatDateTime(val,vbShortDate)
							  		End If
							  		cnt = cnt + 1
								Next
								If Len(psaDate) > 0 Then
									Set rs = conn_max.Execute("SELECT * FROM LungAdditionalStudies" & _
									" WHERE ReferralID = " & Request.QueryString("Referral") & _
									" AND Study = 'PSA'" & _
									" AND StudyDate = '" & psaDate & "'")
									If rs.EOF Then
										conn_max.Execute("INSERT INTO LungAdditionalStudies (ReferralID,Study,StudyDate,Findings)" & _
										" VALUES (" & Request.QueryString("Referral") & ",'PSA','" & psaDate & "','" & Replace(psaResult,"'","''") & "')")
									Else
										conn_max.Execute("UPDATE LungAdditionalStudies SET" & _
										" Findings = '" & Replace(psaResult,"'","''") & "'" & _
										" WHERE ReferralID = " & Request.QueryString("Referral") & _
										" AND Study = 'PSA'" & _
										" AND StudyDate = '" & psaDate & "'")
									End If
									rs.Close
									Set rs = Nothing
								End If
							End If
							cnt = 0
							lab = Split(getLab("QFINT,QFTINT",201),"|")
							For Each val in lab
							  	If cnt = 0 Then
							  		quanResult = Trim(val)
							  	Else
							  		quanDate = FormatDateTime(val,vbShortDate)
							  	End If
							  	cnt = cnt + 1
							Next
							If Len(quanDate) > 0 Then
								Set rs = conn_max.Execute("SELECT * FROM LungAdditionalStudies" & _
								" WHERE ReferralID = " & Request.QueryString("Referral") & _
								" AND Study = 'Quantiferon Gold'" & _
								" AND StudyDate = '" & quanDate & "'")
								If rs.EOF Then
									conn_max.Execute("INSERT INTO LungAdditionalStudies (ReferralID,Study,StudyDate,Findings)" & _
									" VALUES (" & Request.QueryString("Referral") & ",'Quantiferon Gold','" & quanDate & "','" & Replace(quanResult,"'","''") & "')")
								Else
									conn_max.Execute("UPDATE LungAdditionalStudies SET" & _
									" Findings = '" & Replace(quanResult,"'","''") & "'" & _
									" WHERE ReferralID = " & Request.QueryString("Referral") & _
									" AND Study = 'Quantiferon Gold'" & _
									" AND StudyDate = '" & quanDate & "'")
								End If
								rs.Close
								Set rs = Nothing
							End If
							Set rs = conn_max.Execute(studySel)
							Do While Not rs.EOF
								If row = 10 Then%>
									<tr bgcolor="#dbdbdb">
									<td align=center>Study</td>
									<td align=center>Date</td>
									<td align=center>Findings</td>
									<td align=center>Comments</td>
									<td align=center>Due for<br>Pre-Tx F/U<br>Months</td>
									<td align=center>Due Prior to<br>Pre-Tx F/U<br>Local</td>
									<td align=center>Due Prior to<br>Pre-Tx F/U<br>UW</td>
									<td align=center>At Next<br>Pre-Tx F/U</td>
									<td align=center>Xfer to<br>Post-Tx<br>Reminders</td>
									<td align=center>Documents</td>
									</tr>
									<%row = 0
								End If
								row = row + 1%>
								<tr valign=top>
								<td><Select style="font:8pt Arial" name="txtStudy<%=rs("StudyID")%>" onchange="DropDownChanged(this.value,'other<%=rs("StudyID")%>')">
								<Option>
								<%Set rs1 = conn_max.Execute("SELECT * FROM LungStudy ORDER BY Replace(Study,'Other','zzOther')")
								Do While Not rs1.EOF
									Response.Write "<Option value='"&rs1(0)&"'"
									If rs("Study") = rs1(0) Then Response.Write " Selected"
									Response.Write ">"&rs1(0)&"</Option>"
									rs1.MoveNext
								Loop
								rs1.Close
								Set rs1 = Nothing%>
								</Select><input type=hidden name="oldStudy<%=rs("StudyID")%>" value="<%=rs("Study")%>"><br>
								<%If rs("Study") = "Other" Then
									Response.Write "<div id='other" & rs("StudyID") & "' style='display:block'>"
								Else
									Response.Write "<div id='other" & rs("StudyID") & "' style='display:none'>"
								End If%>
								Study: <input style="font:8pt Arial" type=text name="txtOther<%=rs("StudyID")%>" maxlength=50 size=35 value="<%=rs("Other")%>"><br>
								Category: <Select style="font:8pt Arial" name="txtOtherCatg<%=rs("StudyID")%>">
								<Option></Option>
								<%Set rs1 = conn_max.Execute("SELECT distinct Catg,catSeq FROM LungStudy WHERE catSeq is not null ORDER BY catSeq")
								Do While Not rs1.EOF
									Response.Write "<Option value='"&rs1(0)&"'"
									If rs("OtherCatg") = rs1(0) Then Response.Write " Selected"
									Response.Write ">"&rs1(0)&"</Option>"
									rs1.MoveNext
								Loop
								rs1.Close
								Set rs1 = Nothing%>
								</Select></div><input type=hidden name="oldOther<%=rs("StudyID")%>" value="<%=rs("Other")%>"><input type=hidden name="oldOtherCatg<%=rs("StudyID")%>" value="<%=rs("OtherCatg")%>"></td>
								<td><input style="font:8pt Arial" type=text name="txtDate<%=rs("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=rs("StudyDate")%>">
								<input type=hidden name="oldDate<%=rs("StudyID")%>" value="<%=rs("StudyDate")%>"></td>
								<td><textarea style="font:8pt Arial" rows=4 cols=60 name="txtFindings<%=rs("StudyID")%>"><%=rs("Findings")%></textarea>
								<input type=hidden name="oldFindings<%=rs("StudyID")%>" value="<%=rs("Findings")%>"></td>
								<td><textarea style="font:8pt Arial" rows=4 cols=50 name="txtComments<%=rs("StudyID")%>"><%=rs("Comments")%></textarea>
								<input type=hidden name="oldComments<%=rs("StudyID")%>" value="<%=rs("Comments")%>"></td>
								<td align="center"><input type=text name="txtFUDue<%=rs("StudyID")%>" size=2 maxlength=3 value="<%=rs("FUDue")%>" onkeyup="this.value=this.value.replace(/\D/g,'')">
								<input type=hidden name="oldFUDue<%=rs("StudyID")%>" value="<%=rs("FUDue")%>"></td>
								<td align="center" nowrap><input style="font:8pt Arial" type=checkbox name="txtLocationLocal<%=rs("StudyID")%>" value=1 <%If rs("LocationLocal") Then Response.Write "CHECKED"%> onchange="CheckboxChanged(this,'SelectProvMsg<%=rs("StudyID")%>')">
								<input type=hidden name="oldLocationLocal<%=rs("StudyID")%>" value="<%=rs("LocationLocal")%>">
								<span id="SelectProvMsg<%=rs("StudyID")%>" style="display:none;font:8pt Arial;color:purple;font-weight:bold">Select Local Provider:</span>
								<select style="font:8pt Arial" name=txtLocalProvID<%=rs("StudyID")%>>
								<option></option>
								<%Set rs1 = conn_max.Execute("EXEC qProviders @ID=" & Request.QueryString("ID"))
								Do While Not rs1.EOF%>
								  <option value="<%=rs1("PhysicianID")%>" <%If rs("LocalProvID") = rs1("PhysicianID") Then Response.Write "Selected"%>><%=rs1("LName")%>, <%=rs1("FName")%></option>
								  <%rs1.MoveNext
								Loop
								rs1.Close
								Set rs1 = Nothing%>
								</select><input type=hidden name="oldLocalProvID<%=rs("StudyID")%>" value="<%=rs("LocalProvID")%>"></td>
								<td align="center"><input style="font:8pt Arial" type=checkbox name="txtStudyNeeded<%=rs("StudyID")%>" value=1 <%If rs("StudyNeeded") Then Response.Write "CHECKED"%>>
								<input type=hidden name="oldStudyNeeded<%=rs("StudyID")%>" value="<%=rs("StudyNeeded")%>"></td>
								<td align="center"><input style="font:8pt Arial" type=checkbox name="txtNextfu<%=rs("StudyID")%>" value=1 <%If rs("Nextfu") Then Response.Write "CHECKED"%>>
								<input type=hidden name="oldNextfu<%=rs("StudyID")%>" value="<%=rs("Nextfu")%>"></td>
								<td align="center"><input style="font:8pt Arial" type=checkbox name="txtTxXfer<%=rs("StudyID")%>" value=1 <%If rs("TxXfer") Then Response.Write "CHECKED"%>>
								<input type=hidden name="oldTxXfer<%=rs("StudyID")%>" value="<%=rs("TxXfer")%>"></td>
								<td nowrap align=center>
								<%Set rs1 = conn_max.Execute("SELECT DocID,DocSrc,DocSrcOth,updDt,updBy" & _
								" FROM Docs WHERE PatientID = " & Request.QueryString("ID") & _
								" AND DocDt = '" & rs("StudyDate") & "'" & _
								" AND ((DocType = '" & rs("Study") & "' AND DocType <> 'Other')" & _
								" OR (DocType = 'Other' AND LTrim(RTrim(DocTypeOth)) = '" & Trim(rs("Other")) & "'))" & _
								" ORDER BY updDt desc")
								Do While Not rs1.EOF
									Response.Write "<a href=" & Session("max2url") & "lung/docDownload.aspx?ID=" & Request.QueryString("ID") & "&docId=" & rs1("DocID") & " target=doc>" & rs1("updDt") & "&nbsp;("
									If Len(rs1("DocSrc")) > 0 AND rs1("DocSrc") <> "Other" Then
										Response.Write rs1("DocSrc")
									ElseIf rs1("DocSrc") = "Other" AND Len(rs1("DocSrcOth")) > 0 Then
										Response.Write Trim(rs1("DocSrcOth"))
									Else
										Response.Write rs1("updBy")
									End If
									Response.Write ")</a><br>"
									rs1.MoveNext
								Loop
								rs1.Close
								Set rs1 = Nothing
								If Job = "Nurse" Then%>
									<a href="<%=Session("max2url")%>lung/docUpload.aspx?refUpload=1&ID=<%=Request.QueryString("ID")%>&docId=&DocDt=<%=rs("StudyDate")%>&DocType=<%=rs("Study")%>&DocTypeOth=<%=rs("Other")%>"><font color=black>Upload</a>
								<%End If
								Response.Write "</td></tr>"
								rs.MoveNext
							Loop
							rs.Close
							Set rs = Nothing%>
						</table>
						<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<Input Type="reset" Value="Reset">
						<%end If%>
						</form>
		            	<%
		            	Set rs = conn_mind.Execute("SELECT convert(date,a.appt_start_dttm)" &_
		            	" FROM appt_sch a,dd_code d,appt_res ar,prov_alias_id pe" &_
		            	" WHERE a.pat_no = '" & MRN & "'" &_
						" AND a.rev_status = 'A'" &_
						" AND a.appt_status in ('AR','COM')" &_
						" AND a.appt_poc = d.code_value" &_
						" AND d.attr_name = 'CAD-PV1-3.1'" &_
						" AND upper(d.code_descr) in ('LUNG PRE TRANSPLANT','LUNG POST TRANSPLANT')" &_
						" AND a.appt_sch_seq = ar.appt_sch_seq" &_
						" AND ar.res_seg_type = 'AIP'" &_
						" AND ar.res_id = pe.id_value AND pe.id_cd = 'EPIC_ID' AND isnull(pe.deleted_flag,'N') = 'N'" &_
						" AND pe.prov_cd in (30206,711134,20032482,20167152,20192860)" &_
						" ORDER BY a.appt_start_dttm desc")
                		If Not rs.EOF Then lastVisitDt = rs(0)
						rs.Close
						Set rs = Nothing
		            	If Len(lastVisitDt) > 0 Then
		                    Set rs = conn_max.Execute("SELECT * FROM LungPreTxFup" &_
		                    " WHERE PatientID = " & Request.QueryString("ID") &_
		                    " AND ReferralID = " & Request.QueryString("Referral") &_
		                    " AND Done = 0" & _
		                    " ORDER BY FupID desc")
		                    If Not rs.EOF Then
		                    	fupId = rs("FupID")
		                    	dueWeeks = rs("DueWeeks")
		                    	dueMonths = rs("DueMonths")
		                    	reviewDt = rs("ReviewDate")
		                    End If
		                    rs.Close
							Set rs = Nothing
							If Len(fupId) = 0 Then
								Response.End
		                    	'conn_max.Execute("INSERT INTO LungPreTxFup (PatientID,ReferralID) VALUES (" & Request.QueryString("ID") & "," & Request.QueryString("Referral") & ")")
		                    	'Set rs = conn_max.Execute("SELECT MAX(FupID) FROM LungPreTxFup" &_
		                    	'" WHERE PatientID = " & Request.QueryString("ID") &_
		                    	'" AND ReferralID = " & Request.QueryString("Referral") &_
		                    	'" AND Done = 0")
		                    	'fupId = rs(0)
		                    	'rs.Close
								'Set rs = Nothing
							ElseIf Len(reviewDt) > 0 And lastVisitDt > reviewDt Then
		                    	Set rs = conn_max.Execute("SELECT * FROM LungPreTxAppt" &_
		                    	" WHERE FupID = " & fupId &_
		                    	" AND ApptType = 'Next Studies/Labs'" & _
		                    	" AND Done = 1")
		                    	If Not rs.EOF Then
									dueDate = DateAdd("d",dueWeeks * 7,lastVisitDt)
									dueDate = DateAdd("m",dueMonths,dueDate)
		                    		conn_max.Execute("INSERT INTO LungPreTxFup (PatientID,ReferralID,DueWeeks,DueMonths,DueDate)" & _
		                    		" VALUES (" & Request.QueryString("ID") & "," & Request.QueryString("Referral") & "," & dueWeeks & "," & dueMonths & ",'" & dueDate & "')")
		                    		Set rs1 = conn_max.Execute("SELECT MAX(FupID) FROM LungPreTxFup" &_
		                    		" WHERE PatientID = " & Request.QueryString("ID") &_
		                    		" AND ReferralID = " & Request.QueryString("Referral") &_
		                    		" AND Done = 0")
		                    		newFupId = rs1(0)
		                    		rs1.Close
									Set rs1 = Nothing
		                    		conn_max.Execute("INSERT INTO LungPreTxAppt (FupID,ApptType,StudyID,Comment)" &_
		                    		" SELECT " & newFupId & ",ApptType,StudyID,Comment" &_
		                    		" FROM LungPreTxAppt" &_
		                    		" WHERE FupID = " & fupId &_
		                    		" AND Done = 0")
		                    		conn_max.Execute("INSERT INTO LungPreTxAppt (FupID,ApptType,n6MWT,nSpiro,nSpiroDLCO,nSputumCf,nHLA,nVBG,Comment)" & _
		                    		" SELECT " & newFupId & ",ApptType,n6MWT,nSpiro,nSpiroDLCO,nSputumCf,nHLA,nVBG,Comment" &_
		                    		" FROM LungPreTxAppt" &_
		                    		" WHERE FupID = " & fupId &_
		                    		" AND ApptType = 'Next Studies/Labs'" & _
		                    		" AND Done = 1")
		                    		fupId = newFupId
								End If
		                    	rs.Close
								Set rs = Nothing
							End If
					    	conn_max.Execute("DELETE FROM LungPreTxAppt WHERE LungPreTxAppt.FupID = " & fupId & _
							" AND ((ApptType = 'Local Studies' and not exists (select * from LungPreTxFup f,LungAdditionalStudies s where LungPreTxAppt.FupID = f.FupID and f.ReferralID = s.ReferralID and s.LocationLocal = 1 and LungPreTxAppt.StudyID = s.StudyID))" & _
							" OR (ApptType = 'UW Studies' and not exists (select * from LungPreTxFup f,LungAdditionalStudies s where LungPreTxAppt.FupID = f.FupID and f.ReferralID = s.ReferralID and s.StudyNeeded = 1 and LungPreTxAppt.StudyID = s.StudyID))" & _
							" OR (ApptType = 'Next Studies' and not exists (select * from LungPreTxFup f,LungAdditionalStudies s where LungPreTxAppt.FupID = f.FupID and f.ReferralID = s.ReferralID and s.Nextfu = 1 and LungPreTxAppt.StudyID = s.StudyID)))")

		                    Set rs = conn_max.Execute("SELECT * FROM LungPreTxFup WHERE FupID = " & fupId)
		                    reviewDt = rs("ReviewDate")
		                    Response.Write "<hr><form action=apptUpd.asp?MRN=" & MRN & "&ID=" & Request.QueryString("ID") & "&Referral=" & Request.QueryString("Referral") & "&fupId=" & fupId & " method=post>" & _
							"<div id='fup'></div><b>Follow-up Plan</b>"
		                    Response.Write "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" &_
		                    "<input type=hidden name=lastVisitDt value='" & lastVisitDt & "'>" &_
		                    "<tr bgcolor=#dbdbdb><td align=center>Last Visit</td><td align=center>Due to Return</td><td align=center>Local Studies/Labs Due Prior to Next Pre-Tx F/u</td>" & _
		                    "<td align=center>UW Studies/Labs Due Prior to Next Pre-Tx F/u</td><td align=center>Studies/Labs to be Scheduled at Next Pre-Tx F/u</td><td align=center>Action</td></tr>" &_
		                    "<tr valign=top><td align=center>" & lastVisitDt & "</td><td align=center nowrap><input type=text size=1 maxlength=3 name=dueWeeks style='font:8pt Arial' value='" & rs("DueWeeks") & "' onkeypress='return isNumericKey(event)'>weeks" &_
		                    "<input type=text size=1 maxlength=3 name=dueMonths style='font:8pt Arial' value='" & rs("DueMonths") & "' onkeypress='return isNumericKey(event)'>months"
		                    If Len(rs("DueDate")) > 0 Then
		                    	Response.Write "<br>" & rs("DueDate")
		                    	dueDt = DateAdd("m",1,rs("DueDate"))
		                    End If
		                    Response.Write "</td>"
							htm = ""
							Set rs1 = Server.CreateObject("ADODB.Recordset")
							rs1.Open "SELECT s.*,ApptID=isnull(a.ApptID,0),a.Comment,p.LName,p.FName" & _
					        " FROM LungAdditionalStudies s LEFT JOIN LungPreTxAppt a ON a.FupID = " & fupId & " AND ApptType = 'Local Studies' AND s.StudyID = a.StudyID" & _
					        " LEFT JOIN Physicians p ON s.LocalProvID = p.PhysicianID" & _
							" WHERE s.ReferralID = " & Request.QueryString("Referral") & _
							" AND s.LocationLocal = 1" & _
							" ORDER BY Replace(s.Study,'Other','zzOther')",conn_max,1,3
							Do While Not rs1.EOF
							  If Len(rs1("StudyDate")) > 0 Then
							    studyDue = DateAdd("m",rs1("FUDue"),rs1("StudyDate"))
							  Else
							    studyDue = CDate("1/1/1900")
							  End If
							  If Len(dueDt) > 0 And studyDue <= dueDt Then
								If rs1("Study") = "Other" Then
									study = rs1("Other")
								Else
									study = rs1("Study")
								End If
								If Len(htm) > 0 Then htm = htm & "<br>"
								If studyDue > CDate("1/1/1900") Then
									If DateDiff("d",Date,studyDue) < 0 Then htm = htm & "<font color=red><b>"
									htm = htm & study & " (" & studyDue & ")</b></font>"
								Else
									htm = htm & study
								End If
								htm = htm & "<input type=checkbox name=local" & rs1("StudyID")
								If rs1("ApptID") > 0 Then htm = htm & chk
								htm = htm & ">"
								If Len(rs1("LName")) > 0 Then htm = htm & " (" & rs1("LName") & ", " & rs1("FName") & ")"
								htm = htm & "<br><textarea style='font:8pt Arial' rows=4 cols=45 name=localComment" & rs1("StudyID") & ">" & rs1("Comment") & "</textarea>"
							  End If
							  rs1.MoveNext
							Loop
		                    rs1.Close
							Set rs1 = Nothing
							If Len(dueDt) = 0 Then htm = "(enter due to return)"
							Response.Write "<td nowrap>" & htm & "</td>"
							htm = ""
							Set rs1 = conn_max.Execute("SELECT s.*,ApptID=isnull(a.ApptID,0),a.Comment" & _
					        " FROM LungAdditionalStudies s LEFT JOIN LungPreTxAppt a ON a.FupID = " & fupId & " AND ApptType = 'UW Studies' AND s.StudyID = a.StudyID" & _
							" WHERE s.ReferralID = " & Request.QueryString("Referral") & _
							" AND s.StudyNeeded = 1" & _
							" ORDER BY Replace(s.Study,'Other','zzOther')")
							Do While Not rs1.EOF
							  If Len(rs1("StudyDate")) > 0 Then
							    studyDue = DateAdd("m",rs1("FUDue"),rs1("StudyDate"))
							  Else
							    studyDue = CDate("1/1/1900")
							  End If
							  If Len(dueDt) > 0 And studyDue <= dueDt Then
								If rs1("Study") = "Other" Then
									study = rs1("Other")
								Else
									study = rs1("Study")
								End If
								If Len(htm) > 0 Then htm = htm & "<br>"
								If studyDue > CDate("1/1/1900") Then
									If DateDiff("d",Date,studyDue) < 0 Then htm = htm & "<font color=red><b>"
									htm = htm & study & " (" & studyDue & ")</b></font>"
								Else
									htm = htm & study
								End If
								htm = htm & "<input type=checkbox name=uw" & rs1("StudyID")
								If rs1("ApptID") > 0 Then htm = htm & chk
								htm = htm & ">"
								htm = htm & "<br><textarea style='font:8pt Arial' rows=4 cols=45 name=uwComment" & rs1("StudyID") & ">" & rs1("Comment") & "</textarea>"
							  End If
							  rs1.MoveNext
							Loop
		                    rs1.Close
							Set rs1 = Nothing
							If Len(dueDt) = 0 Then htm = "(enter due to return)"
							Response.Write "<td nowrap>" & htm & "</td>"
							htm = "<td><table cellpadding=0 cellspacing=0 style='font:8pt Arial'><tr valign=top><td nowrap>"
		                    If Len(rs("DueDate")) > 0 And annualComDt >= DateAdd("m",-1,rs("DueDate")) And annualComDt <= DateAdd("m",1,rs("DueDate")) Then
		                    	htm = htm & "<b>*Annual Committee Review Due after this appointment*</b><br>"
						    End If
							Set rs1 = conn_max.Execute("SELECT a.*" &_
							" FROM LungPreTxFup f LEFT JOIN LungPreTxAppt a ON f.FupID = a.FupID AND a.ApptType = 'Next Studies/Labs'" &_
							" WHERE f.FupID = " & fupId)
							If Len(dueDt) > 0 Then
				              htm = htm & "6MWT<input type=checkbox name=n6MWT"
		                      If rs1("n6MWT") Then htm = htm & chk
		                      htm = htm & "> Spiro<input type=checkbox name=nSpiro"
		                      If rs1("nSpiro") Then htm = htm & chk
		                      htm = htm & "> Spiro/DLCO<input type=checkbox name=nSpiroDLCO"
		                      If rs1("nSpiroDLCO") Then htm = htm & chk
		                      htm = htm & "><br>Sputum - Bacterial for CF, AFB, Fungal<input type=checkbox name=nSputumCf"
		                      If rs1("nSputumCf") Then htm = htm & chk
		                      htm = htm & "><br>Sputum - Bacterial Non-CF, Fungal, AFB<input type=checkbox name=nSputumCx"
		                      If rs1("nSputumCx") Then htm = htm & chk
							  Response.Write htm & ">"
							Else
							  Response.Write htm & "(enter due to return)"
							End If
		                    rs1.Close
							Set rs1 = Nothing
							htm = ""
							Set rs1 = conn_max.Execute("SELECT s.*,ApptID=isnull(a.ApptID,0)" & _
					        " FROM LungAdditionalStudies s LEFT JOIN LungPreTxAppt a ON a.FupID = " & fupId & " AND ApptType = 'Next Studies' AND s.StudyID = a.StudyID" & _
							" WHERE s.ReferralID = " & Request.QueryString("Referral") & _
							" AND s.Nextfu = 1" & _
							" ORDER BY Replace(s.Study,'Other','zzOther')")
							Do While Not rs1.EOF
							  If Len(rs1("StudyDate")) > 0 Then
							    studyDue = DateAdd("m",rs1("FUDue"),rs1("StudyDate"))
							  Else
							    studyDue = CDate("1/1/1900")
							  End If
							  If Len(dueDt) > 0 And studyDue <= dueDt Then
								If rs1("Study") = "Other" Then
									study = rs1("Other")
								Else
									study = rs1("Study")
								End If
								If Len(htm) > 0 Then htm = htm & "<br>"
								htm = htm & study & "<input type=checkbox name=next" & rs1("StudyID")
								If rs1("ApptID") > 0 Then htm = htm & chk
								htm = htm & ">"
							  End If
							  rs1.MoveNext
							Loop
		                    rs1.Close
							Set rs1 = Nothing
							If Len(htm) > 0 Then htm = "<br>" & htm
							Response.Write htm
							htm = ""
							Set rs1 = conn_max.Execute("SELECT a.*" &_
							" FROM LungPreTxFup f LEFT JOIN LungPreTxAppt a ON f.FupID = a.FupID AND a.ApptType = 'Next Studies/Labs'" &_
							" WHERE f.FupID = " & fupId)
							If Len(dueDt) > 0 Then
				              htm = htm & "HLA<input type=checkbox name=nHLA"
		                      If rs1("nHLA") Then htm = htm & chk
		                      htm = htm & "> " & getLabPanelDt("RHLAPH,RHLAM,RHLAS,RHABM,RH2DRQ,RHLAMS")
		                      htm = htm & "<br>VBG<input type=checkbox name=nVBG"
		                      If rs1("nVBG") Then htm = htm & chk
		                      htm = htm & "> " & getLabPanelDt("VG,VBG")
		                      htm = htm & "<br>BMP<input type=checkbox name=nBMP"
		                      If rs1("nBMP") Then htm = htm & chk
		                      htm = htm & "> " & getLabPanelCat("BMP","Chemistry")
		                      htm = htm & "<br>CMP<input type=checkbox name=nCMP"
		                      If rs1("nCMP") Then htm = htm & chk
		                      htm = htm & "> " & getLabPanelDt("COMP")
		                      htm = htm & "<br>CBC<input type=checkbox name=nCBC"
		                      If rs1("nCBC") Then htm = htm & chk
		                      htm = htm & "> " & getLabPanelCat("CBC,CBD","Hematology")
		                      htm = htm & "<br>Vitamin D<input type=checkbox name=nVitD"
		                      If rs1("nVitD") Then htm = htm & chk
		                      htm = htm & "> " & getLabPanelDt("VITDG,VITDG2")
		                      htm = htm & "<br>HIV<input type=checkbox name=nHIV"
		                      If rs1("nHIV") Then htm = htm & chk
		                      htm = htm & "> " & getLabDt("H12ER,HAGAB","65")
		                      htm = htm & "<br>HCV<input type=checkbox name=nHCV"
		                      If rs1("nHCV") Then htm = htm & chk
		                      htm = htm & "> " & getLabDt("HCABR,HCABRX","63")
		                      htm = htm & "<br>Syphilis<input type=checkbox name=nSyphilis"
		                      If rs1("nSyphilis") Then htm = htm & chk
		                      htm = htm & "> " & getLabDt("SYPHGI,SYPHT","195")
		                      htm = htm & "<br>Urinalysis<input type=checkbox name=nUrinalysis"
		                      If rs1("nUrinalysis") Then htm = htm & chk
		                      htm = htm & "> " & getLabPanelDt("UACHM,UMAC,UMACRX,UAM,UMIC,UAW,UAWK")
		                      htm = htm & "<br>HBV PCR<input type=checkbox name=nHBVPCR"
		                      If rs1("nHBVPCR") Then htm = htm & chk
		                      htm = htm & "> " & getLabDt("HBVPQR,HBVQR","113")
		                      htm = htm & "<br>HBV sAb<input type=checkbox name=nHBVsAb"
		                      If rs1("nHBVsAb") Then htm = htm & chk
		                      htm = htm & "> " & getLabDt("BSAB","61")
		                      htm = htm & "<br>HCV PCR<input type=checkbox name=nHCVPCR"
		                      If rs1("nHCVPCR") Then htm = htm & chk
		                      htm = htm & "> " & getLabDt("HCQNR","148")
		                      comment = rs1("Comment")
							End If
		                    rs1.Close
							Set rs1 = Nothing
							Response.Write "<br>" & htm & "</td><td><textarea style='font:8pt Arial' rows=10 cols=30 name=comment>" & comment & "</textarea></td></tr></table></td><td align=center>"
		                    If FullAccess Then
		                    	Response.Write "<input type=submit name=btnSubmit value='Save' style='font:8pt Arial'><p/>"
		                    	If rs("Reviewed") Then
		                    		If Len(reviewDt) = 0 Then
		                    			Response.Write "<font color=red><b>Error: F/U plan reviewed, but has no review date.  <a Href='mailto:arich@uw.edu'>Contact Support</a> for assistance."
		                    			Response.End
		                    		End If
		                    		Response.Write "<a target=_blank href=" & Session("max2Url") & "lung/apptPreTx.aspx?ID=" & Request("ID") & ">PSS Plan " & DateValue(reviewDt) & "</a>"
		                    	ElseIf Len(dueDt) > 0 Then
		                    		Response.Write "<input type=submit name=btnSubmit value='Send to PSS' style='font:8pt Arial'>"
		                    		Set rs1 = conn_max.Execute("SELECT ReviewDate FROM LungPreTxFup" &_
		                    		" WHERE PatientID = " & Request.QueryString("ID") &_
		                    		" AND ReferralID = " & Request.QueryString("Referral") &_
		                    		" AND FupID < " & fupId &_
		                    		" AND Done = 0" &_
		                    		" AND Reviewed = 1")
		                    		If Not rs1.EOF Then
		                    			If Len(rs1("ReviewDate")) = 0 Then
		                    				Response.Write "<font color=red><b>Error: Previous F/U plan reviewed, but has no review date.  <a Href='mailto:arich@uw.edu'>Contact Support</a> for assistance."
		                    				Response.End
		                    			End If
		                    			Response.Write "<p/><a target=_blank href=" & Session("max2Url") & "lung/apptPreTx.aspx?ID=" & Request("ID") & ">Old PSS Plan " & DateValue(rs1("ReviewDate")) & "</a>"
		                    		End If
		                    		rs1.Close
									Set rs1 = Nothing
		                    	End If
		                    End If
		                    rs.Close
							Set rs = Nothing
		                    Response.Write "<p/><a target=_blank href=../reports/LetterPreTxFup.asp?ID="&Request("ID")&"&Referral="&Request.QueryString("Referral")&"&fupId="&fupId&">Patient Letter</a>"
							cnt = 0
							Set rs1 = conn_max.Execute("SELECT distinct s.LocalProvID,p.LName,p.FName" & _
					        " FROM LungAdditionalStudies s INNER JOIN LungPreTxAppt a ON a.FupID = " & fupId & " AND ApptType = 'Local Studies' AND s.StudyID = a.StudyID" & _
					        " INNER JOIN Physicians p ON s.LocalProvID = p.PhysicianID" & _
							" WHERE s.ReferralID = " & Request.QueryString("Referral") & _
							" AND s.LocationLocal = 1" & _
							" ORDER BY p.LName,p.FName")
							Do While Not rs1.EOF
							  If cnt = 0 Then Response.Write "<p/>Provider Letters"
		                      Response.Write "<br><a target=_blank href=../reports/LetterStudiesCover.asp?ID="&Request("ID")&"&fupId="&fupId&"&prov="&rs1("LocalProvID")&">"&rs1("LName")&", "&rs1("FName")&"</a>"
							  cnt = cnt + 1
							  rs1.MoveNext
							Loop
		                    rs1.Close
							Set rs1 = Nothing
		                    Response.Write "</td></tr></table></form>"
		                End If
		End If
		objRS.Close
		Set objRS = Nothing
		Set objParm = Nothing
		Set objCmd3 = Nothing
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		conn_max.Close
		Set conn_max = Nothing

            	Function GetLab(mcode,labnum)
					Dim mySql,resultu,resulth,resulte,labuDt,labhDt,labeDt
					labuDt = CDate("1/1/1900")
					labhDt = labuDt
					labeDt = labuDt
				    mySql = "SELECT b.collect_dttm,result=convert(varchar,r.result)" & _
				    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,mcode m" & _
				    " WHERE i1.id = '" & MRN & "'" & _
				    " AND i1.ent_id = i2.ent_id" & _
				    " AND i2.id = b.pat_no" & _
				    " AND b.result_status = 'F'" & _
				    " AND b.pat_no = r.pat_no" & _
				    " AND r.result is not null" & _
				    " AND b.lab_batt_seq = r.lab_batt_seq" & _
				    " AND r.test_mcode_seq = m.mcode_seq" & _
				    " AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
				    " UNION SELECT b.collect_dttm,result=t.lab_result_txt" & _
				    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,lab_result_txt t,mcode m" & _
				    " WHERE i1.id = '" & MRN & "'" & _
				    " AND i1.ent_id = i2.ent_id" & _
				    " AND i2.id = b.pat_no" & _
				    " AND b.result_status = 'F'" & _
				    " AND b.pat_no = r.pat_no" & _
				    " AND r.result is null" & _
				    " AND b.lab_batt_seq = r.lab_batt_seq" & _
				    " AND r.test_mcode_seq = m.mcode_seq" & _
				    " AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
				    " AND r.pat_no = t.pat_no" & _
				    " AND r.lab_result_seq = t.lab_result_seq" & _
				    " AND len(t.lab_result_txt) > 0" & _
				    " AND lower(t.lab_result_txt) not like '%cancel%'" & _
				    " AND lower(t.lab_result_txt) not like '%correction%'" & _
				    " AND t.lab_result_txt_order = 0" & _
				    " AND t.note_no = 0" & _
				    " ORDER BY b.collect_dttm desc"
            		Set rs = conn_mind.Execute(mySql)
            		If Not rs.EOF Then
                		labuDt = CDate(rs("collect_dttm"))
                		resultu = rs("result")
                	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = conn_mindh.Execute(mySql)
            		If Not rs.EOF Then
                		labhDt = CDate(rs("collect_dttm"))
                		resulth = rs("result")
                	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		" FROM LabValues" & _
            		" WHERE PatientID = " &Request.QueryString ("ID")& _
            		" AND LabNum = " & labnum & _
            		" AND Len(LabValue) > 0" & _
            		" ORDER BY LabDate desc")
            		If Not rs.EOF Then
                		labeDt = CDate(rs(0))
                		resulte = rs(1)
                	End If
            		rs.Close
					Set rs = Nothing
            		If labuDt > labhDt And labuDt > labeDt Then
            			GetLab = resultu & "|" & labuDt
            		ElseIf labhDt > labuDt And labhDt > labeDt Then
            			GetLab = resulth & "|" & labhDt
            		ElseIf Len(resulte) > 0 Then
            			GetLab = resulte & "|" & labeDt
            		End If
				End Function

            	Function GetLabDt(mcode,labnum)
					Dim mySql,rsm,labuDt,labhDt,labeDt
					labuDt = CDate("1/1/1900")
					labhDt = labuDt
					labeDt = labuDt
            		mySql = "SELECT DISTINCT b.collect_dttm" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND b.result_status = 'F'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq" & _
            		" AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
            		" ORDER BY b.collect_dttm desc"
            		Set rsm = conn_mind.Execute(mySql)
            		If Not rsm.EOF Then
                		labuDt = CDate(rsm("collect_dttm"))
                	End If
            		rsm.Close
					Set rsm = Nothing
            		Set rsm = conn_mindh.Execute(mySql)
            		If Not rsm.EOF Then
                		labhDt = CDate(rsm("collect_dttm"))
                	End If
            		rsm.Close
					Set rsm = Nothing
            		Set rsm = conn_max.Execute("SELECT DISTINCT LabDate" & _
            		" FROM LabValues" & _
            		" WHERE PatientID = " &Request.QueryString ("ID")& _
            		" AND LabNum = " & labnum & _
            		" AND Len(LabValue) > 0" & _
            		" ORDER BY LabDate desc")
            		If Not rsm.EOF Then
                		labeDt = CDate(rsm(0))
                	End If
            		rsm.Close
					Set rsm = Nothing
            		If labuDt > labhDt And labuDt > labeDt Then
            			GetLabDt = labuDt
            		ElseIf labhDt > labuDt And labhDt > labeDt Then
            			GetLabDt = labhDt
            		ElseIf labeDt > labuDt And labeDt > labhDt Then
            			GetLabDt = labeDt
            		End If
				End Function

            	Function GetLabPanelDt(mcode)
					Dim mySql,rsm,labDt
            		mySql = "SELECT b.collect_dttm" & _
            		" FROM mindu.dbo.pat_id i1,mindu.dbo.pat_id i2,mindu.dbo.lab_batt b,mindu.dbo.mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND b.result_status = 'F'" & _
            		" AND b.batt_mcode_seq = m.mcode_seq" & _
            		" AND m.mcode in ('" & Replace(mcode,",","','") & "')"
            		mySql = mySql & " UNION " & Replace(mySql,"mindu.","mindh.") & " ORDER BY b.collect_dttm desc"
            		Set rsm = conn_mind.Execute(mySql)
            		If Not rsm.EOF Then labDt = rsm(0)
            		rsm.Close
					Set rsm = Nothing
					GetLabPanelDt = labDt
				End Function

            	Function GetLabPanelCat(mcode,labCat)
					Dim mySql,rsm,labuDt,labeDt
					labuDt = CDate("1/1/1900")
					labeDt = labuDt
            		mySql = "SELECT b.collect_dttm" & _
            		" FROM mindu.dbo.pat_id i1,mindu.dbo.pat_id i2,mindu.dbo.lab_batt b,mindu.dbo.mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND b.result_status = 'F'" & _
            		" AND b.batt_mcode_seq = m.mcode_seq" & _
            		" AND m.mcode in ('" & Replace(mcode,",","','") & "')"
            		mySql = mySql & " UNION " & Replace(mySql,"mindu.","mindh.") & " ORDER BY b.collect_dttm desc"
            		Set rsm = conn_mind.Execute(mySql)
            		If Not rsm.EOF Then labuDt = rsm(0)
            		rsm.Close
					Set rsm = Nothing
            		Set rsm = conn_max.Execute("SELECT l.LabDate" & _
            		" FROM LabValues l,LungLabCode c" & _
            		" WHERE l.PatientID = " & Request.QueryString ("ID") & _
            		" AND Len(l.LabValue) > 0" & _
            		" AND l.LabNum = c.LabNum" & _
            		" AND c.LabCat = '" & labCat & "'" & _
            		" ORDER BY l.LabDate desc")
            		If Not rsm.EOF Then labeDt = rsm(0)
            		rsm.Close
					Set rsm = Nothing
            		If labuDt > labeDt Then
            			GetLabPanelCat = labuDt
            		ElseIf labeDt > labuDt Then
            			GetLabPanelCat = labeDt
            		End If
				End Function
		%>
	</body>
</html>