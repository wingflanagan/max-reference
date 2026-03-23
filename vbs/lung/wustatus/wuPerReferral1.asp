<html>
	<head>
		<title>MAX Post-Consultation</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor=white>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<script language="javascript">
function DropDownChanged(objValue,objField) {
  if (objValue == "Other") {
    document.getElementById(objField).style.display = "block";
    document.getElementById(objField).select();
    document.getElementById(objField).focus();
  }
  else {
    document.getElementById(objField).style.display = "none";
  }
}
</script>
	</head>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
					<%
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
					Dim oRS1
					Dim objRSNurse
					Dim objRSAll
					Dim objRSPCC
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objRSCr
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
					Dim conn_mind,conn_mindh,rs,rs1,MRN,studySel,studyId,chg,psaSql,psaResult,psaDate,quanResult,quanDate
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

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
					MRN = "U"&Replace(objRS2("HospitalNum"),"-","")
					%>

			<tr>

				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing
					If objRS2("Gender") = "F" Then psaSql = " AND a.Study != 'PSA'"

					studySel ="SELECT a.StudyID,a.Study,a.Other,a.StudyDate,StudyNeeded=isnull(a.StudyNeeded,0),LocationLocal=isnull(a.LocationLocal,0)" & _
					",Findings=isnull(a.Findings,''),Comments=isnull(a.Comments,''),UpdUser,UpdDate" & _
					" FROM LungAdditionalStudies a,LungStudy b" & _
					" WHERE a.ReferralID = " & Request.QueryString("Referral") & psaSql & _
					" AND a.Study = b.Study" & _
					" ORDER BY Replace(a.Study,'Other','zzOther'),a.StudyDate desc"

			If not objRS2("PatientType")="XOutside Tx"  Then
				If Request.Form("Action") = "Update" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE WorkupLung SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ",WUType = '" & Request.Form("txtWUType") & "'"

					If Request.Form("txtSocialWorkNA")=1 Then
					strSQL = strSQL & ", SocialWorkNA = 1 "
					Else strSQL = strSQL & ", SocialWorkNA = 0 "
					End If
					If Len(Request.Form("txtSocialWorkDate"))=0 Then
						strSQL = strSQL & ", SocialWorkDate = Null"
					Else
					strSQL = strSQL & ", SocialWorkDate = '"& Cstr(Request.Form("txtSocialWorkDate")) & "'"
					End If
					strSQL = strSQL & ", SocialWorkTime = '"& Cstr(Request.Form("txtSocialWorkTime")) & "'"
					strSQL = strSQL & ", SocialWorkWith = '"& Cstr(Request.Form("txtSocialWorkWith")) & "'"
					If Len(Request.Form("txtSocialWorkReceivedDate"))=0 Then
						strSQL = strSQL & ", SocialWorkReceivedDate = Null"
					Else
					strSQL = strSQL & ", SocialWorkReceivedDate = '"& Cstr(Request.Form("txtSocialWorkReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtSocialWorkReviewedDate"))=0 Then
						strSQL = strSQL & ", SocialWorkReviewedDate = Null"
					Else
					strSQL = strSQL & ", SocialWorkReviewedDate = '"& Cstr(Request.Form("txtSocialWorkReviewedDate")) & "'"
					End If
					If Len(Request.Form("cboSocialWorkID"))=0 Then
						strSQL = strSQL & ", SocialWorkID = Null"
					Else
					strSQL = strSQL & ", SocialWorkID = " &Cstr(Request.Form("cboSocialWorkID")) & " "
					End If
					strSQL = strSQL & ", SocialWorkNote = '" &Cstr(newstr(Request.Form("txtSocialWorkNote"))) & "' "

					If Request.Form("txtFinNA")=1 Then
					strSQL = strSQL & ", FinNA = 1 "
					Else strSQL = strSQL & ", FinNA = 0 "
					End If
					If Len(Request.Form("txtFinDate"))=0 Then
						strSQL = strSQL & ", FinDate = Null"
					Else
					strSQL = strSQL & ", FinDate = '"& Cstr(Request.Form("txtFinDate")) & "'"
					End If
					strSQL = strSQL & ", FinTime = '"& Cstr(Request.Form("txtFinTime")) & "'"
					strSQL = strSQL & ", FinWith = '"& Cstr(Request.Form("txtFinWith")) & "'"
					If Len(Request.Form("txtFinReceivedDate"))=0 Then
						strSQL = strSQL & ", FinReceivedDate = Null"
					Else
					strSQL = strSQL & ", FinReceivedDate = '"& Cstr(Request.Form("txtFinReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtFinReviewedDate"))=0 Then
						strSQL = strSQL & ", FinReviewedDate = Null"
					Else
					strSQL = strSQL & ", FinReviewedDate = '"& Cstr(Request.Form("txtFinReviewedDate")) & "'"
					End If
					If Len(Request.Form("cboFinID"))=0 Then
						strSQL = strSQL & ", FinID = Null"
					Else
					strSQL = strSQL & ", FinID = " &Cstr(Request.Form("cboFinID")) & " "
					End If
					strSQL = strSQL & ", FinNote = '" &Cstr(newstr(Request.Form("txtFinNote"))) & "' "

					If Request.Form("txtOsteoNA")=1 Then
					strSQL = strSQL & ", OsteoNA = 1 "
					Else strSQL = strSQL & ", OsteoNA = 0 "
					End If
					If Len(Request.Form("txtOsteoDate"))=0 Then
						strSQL = strSQL & ", OsteoDate = Null"
					Else
					strSQL = strSQL & ", OsteoDate = '"& Cstr(Request.Form("txtOsteoDate")) & "'"
					End If
					strSQL = strSQL & ", OsteoTime = '"& Cstr(Request.Form("txtOsteoTime")) & "'"
					strSQL = strSQL & ", OsteoWith = '"& Cstr(Request.Form("txtOsteoWith")) & "'"
					If Len(Request.Form("txtOsteoReceivedDate"))=0 Then
						strSQL = strSQL & ", OsteoReceivedDate = Null"
					Else
					strSQL = strSQL & ", OsteoReceivedDate = '"& Cstr(Request.Form("txtOsteoReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtOsteoReviewedDate"))=0 Then
						strSQL = strSQL & ", OsteoReviewedDate = Null"
					Else
					strSQL = strSQL & ", OsteoReviewedDate = '"& Cstr(Request.Form("txtOsteoReviewedDate")) & "'"
					End If
					If Len(Request.Form("cboOsteoID"))=0 Then
						strSQL = strSQL & ", OsteoID = Null"
					Else
					strSQL = strSQL & ", OsteoID = " &Cstr(Request.Form("cboOsteoID")) & " "
					End If
					strSQL = strSQL & ", OsteoNote = '" &Cstr(newstr(Request.Form("txtOsteoNote"))) & "' "

					If Request.Form("txtThoSurgNA")=1 Then
					strSQL = strSQL & ", ThoSurgNA = 1 "
					Else strSQL = strSQL & ", ThoSurgNA = 0 "
					End If
					If Len(Request.Form("txtThoSurgDate"))=0 Then
						strSQL = strSQL & ", ThoSurgDate = Null"
					Else
					strSQL = strSQL & ", ThoSurgDate = '"& Cstr(Request.Form("txtThoSurgDate")) & "'"
					End If
					strSQL = strSQL & ", ThoSurgTime = '"& Cstr(Request.Form("txtThoSurgTime")) & "'"
					strSQL = strSQL & ", ThoSurgWith = '"& Cstr(Request.Form("txtThoSurgWith")) & "'"
					If Len(Request.Form("txtThoSurgReviewedDate"))=0 Then
						strSQL = strSQL & ", ThoSurgReviewedDate = Null"
					Else
					strSQL = strSQL & ", ThoSurgReviewedDate = '"& Cstr(Request.Form("txtThoSurgReviewedDate")) & "'"
					End If
					If Len(Request.Form("txtThoSurgReceivedDate"))=0 Then
						strSQL = strSQL & ", ThoSurgReceivedDate = Null"
					Else
					strSQL = strSQL & ", ThoSurgReceivedDate = '"& Cstr(Request.Form("txtThoSurgReceivedDate")) & "'"
					End If
					If Len(Request.Form("cboThoSurgID"))=0 Then
						strSQL = strSQL & ", ThoSurgID = Null"
					Else
					strSQL = strSQL & ", ThoSurgID = " &Cstr(Request.Form("cboThoSurgID")) & " "
					End If
					strSQL = strSQL & ", ThoSurgNote = '" &Cstr(newstr(Request.Form("txtThoSurgNote"))) & "' "

					If Request.Form("txtNutritionNA")=1 Then
					strSQL = strSQL & ", NutritionNA = 1 "
					Else strSQL = strSQL & ", NutritionNA = 0 "
					End If
					If Len(Request.Form("txtNutritionDate"))=0 Then
						strSQL = strSQL & ", NutritionDate = Null"
					Else
					strSQL = strSQL & ", NutritionDate = '"& Cstr(Request.Form("txtNutritionDate")) & "'"
					End If
					strSQL = strSQL & ", NutritionTime = '"& Cstr(Request.Form("txtNutritionTime")) & "'"
					strSQL = strSQL & ", NutritionWith = '"& Cstr(Request.Form("txtNutritionWith")) & "'"
					If Len(Request.Form("txtNutritionReceivedDate"))=0 Then
						strSQL = strSQL & ", NutritionReceivedDate = Null"
					Else
					strSQL = strSQL & ", NutritionReceivedDate = '"& Cstr(Request.Form("txtNutritionReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtNutritionReviewedDate"))=0 Then
						strSQL = strSQL & ", NutritionReviewedDate = Null"
					Else
					strSQL = strSQL & ", NutritionReviewedDate = '"& Cstr(Request.Form("txtNutritionReviewedDate")) & "'"
					End If
					If Len(Request.Form("cboNutritionID"))=0 Then
						strSQL = strSQL & ", NutritionID = Null"
					Else
					strSQL = strSQL & ", NutritionID = " &Cstr(Request.Form("cboNutritionID")) & " "
					End If
					strSQL = strSQL & ", NutritionNote = '" &Cstr(newstr(Request.Form("txtNutritionNote"))) & "' "

					If Request.Form("txtRePulmNA")=1 Then
					strSQL = strSQL & ", RePulmNA = 1 "
					Else strSQL = strSQL & ", RePulmNA = 0 "
					End If
					If Len(Request.Form("txtRePulmDate"))=0 Then
						strSQL = strSQL & ", RePulmDate = Null"
					Else
					strSQL = strSQL & ", RePulmDate = '"& Cstr(Request.Form("txtRePulmDate")) & "'"
					End If
					strSQL = strSQL & ", RePulmTime = '"& Cstr(Request.Form("txtRePulmTime")) & "'"
					strSQL = strSQL & ", RePulmWith = '"& Cstr(Request.Form("txtRePulmWith")) & "'"
					If Len(Request.Form("txtRePulmReceivedDate"))=0 Then
						strSQL = strSQL & ", RePulmReceivedDate = Null"
					Else
					strSQL = strSQL & ", RePulmReceivedDate = '"& Cstr(Request.Form("txtRePulmReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtRePulmReviewedDate"))=0 Then
						strSQL = strSQL & ", RePulmReviewedDate = Null"
					Else
					strSQL = strSQL & ", RePulmReviewedDate = '"& Cstr(Request.Form("txtRePulmReviewedDate")) & "'"
					End If
					If Len(Request.Form("cboRePulmID"))=0 Then
						strSQL = strSQL & ", RePulmID = Null"
					Else
					strSQL = strSQL & ", RePulmID = " &Cstr(Request.Form("cboRePulmID")) & " "
					End If
					strSQL = strSQL & ", RePulmNote = '" &Cstr(newstr(Request.Form("txtRePulmNote"))) & "' "

					If Request.Form("txtClassNA")=1 Then
					strSQL = strSQL & ", ClassNA = 1 "
					Else strSQL = strSQL & ", ClassNA = 0 "
					End If
					If Len(Request.Form("txtClassDate"))=0 Then
						strSQL = strSQL & ", ClassDate = Null"
					Else
					strSQL = strSQL & ", ClassDate = '"& Cstr(Request.Form("txtClassDate")) & "'"
					End If
					strSQL = strSQL & ", ClassTime = '"& Cstr(Request.Form("txtClassTime")) & "'"
					strSQL = strSQL & ", ClassWith = '"& Cstr(Request.Form("txtClassWith")) & "'"
					If Len(Request.Form("txtClassReceivedDate"))=0 Then
						strSQL = strSQL & ", ClassReceivedDate = Null"
					Else
					strSQL = strSQL & ", ClassReceivedDate = '"& Cstr(Request.Form("txtClassReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtClassReviewedDate"))=0 Then
						strSQL = strSQL & ", ClassReviewedDate = Null"
					Else
					strSQL = strSQL & ", ClassReviewedDate = '"& Cstr(Request.Form("txtClassReviewedDate")) & "'"
					End If
					If Len(Request.Form("cboClassID"))=0 Then
						strSQL = strSQL & ", ClassID = Null"
					Else
					strSQL = strSQL & ", ClassID = " &Cstr(Request.Form("cboClassID")) & " "
					End If
					strSQL = strSQL & ", ClassNote = '" &Cstr(newstr(Request.Form("txtClassNote"))) & "' "
					If Request.Form("txtOtherNA")=1 Then
					strSQL = strSQL & ", OtherNA = 1 "
					Else strSQL = strSQL & ", OtherNA = 0 "
					End If
					If Len(Request.Form("txtOtherDate"))=0 Then
						strSQL = strSQL & ", OtherDate = Null"
					Else
					strSQL = strSQL & ", OtherDate = '"& Cstr(Request.Form("txtOtherDate")) & "'"
					End If
					strSQL = strSQL & ", OtherTime = '"& Cstr(Request.Form("txtOtherTime")) & "'"
					strSQL = strSQL & ", OtherWith = '"& Cstr(Request.Form("txtOtherWith")) & "'"
					If Len(Request.Form("txtOtherReceivedDate"))=0 Then
						strSQL = strSQL & ", OtherReceivedDate = Null"
					Else
					strSQL = strSQL & ", OtherReceivedDate = '"& Cstr(Request.Form("txtOtherReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtOtherReviewedDate"))=0 Then
						strSQL = strSQL & ", OtherReviewedDate = Null"
					Else
					strSQL = strSQL & ", OtherReviewedDate = '"& Cstr(Request.Form("txtOtherReviewedDate")) & "'"
					End If
					If Len(Request.Form("cboOtherID"))=0 Then
						strSQL = strSQL & ", OtherID = Null"
					Else
					strSQL = strSQL & ", OtherID = " &Cstr(Request.Form("cboOtherID")) & " "
					End If
					strSQL = strSQL & ", OtherConsult = '"& Cstr(Request.Form("txtOtherConsult")) & "'"
					strSQL = strSQL & ", OtherNote = '" &Cstr(newstr(Request.Form("txtOtherNote"))) & "' "
					If Request.Form("txtReasonIns") = 1 Then
						strSQL = strSQL & ", ReasonIns = 1 "
					Else
						strSQL = strSQL & ", ReasonIns = 0 "
					End If
					If Request.Form("txtReasonMedCard") = 1 Then
						strSQL = strSQL & ", ReasonMedCard = 1 "
					Else
						strSQL = strSQL & ", ReasonMedCard = 0 "
					End If
					If Request.Form("txtReasonMedLiver") = 1 Then
						strSQL = strSQL & ", ReasonMedLiver = 1 "
					Else
						strSQL = strSQL & ", ReasonMedLiver = 0 "
					End If
					If Request.Form("txtReasonMedEsoph") = 1 Then
						strSQL = strSQL & ", ReasonMedEsoph = 1 "
					Else
						strSQL = strSQL & ", ReasonMedEsoph = 0 "
					End If
					If Request.Form("txtReasonCaregiver") = 1 Then
						strSQL = strSQL & ", ReasonCaregiver = 1 "
					Else
						strSQL = strSQL & ", ReasonCaregiver = 0 "
					End If
					If Request.Form("txtReasonPsych") = 1 Then
						strSQL = strSQL & ", ReasonPsych = 1 "
					Else
						strSQL = strSQL & ", ReasonPsych = 0 "
					End If
					If Request.Form("txtLocationLocalUW") = 1 Then
						strSQL = strSQL & ", LocationLocalUW = 1 "
					Else
						strSQL = strSQL & ", LocationLocalUW = 0 "
					End If
					If Request.Form("txtLocationUW") = 1 Then
						strSQL = strSQL & ", LocationUW = 1 "
					Else
						strSQL = strSQL & ", LocationUW = 0 "
					End If
					strSQL = strSQL & ", WUComments = '" &Cstr(newstr(Request.Form("txtWUComments"))) & "'"
					strSQL = strSQL & ", FollowupAppoint = '" &Cstr(newstr(Request.Form("txtFollowupAppoint"))) & "'"
					strSQL = strSQL & ", ReasonOther = '" &Cstr(newstr(Request.Form("txtReasonOther"))) & "'"
					strSQL = strSQL & ", NutStat = '" &Cstr(newstr(Request.Form("txtNutStat"))) & "'"
					If Len(Request.Form("txtDateFU"))=0 Then
						strSQL = strSQL & ", DateFU = Null"
					Else
					strSQL = strSQL & ", DateFU = '"& Cstr(Request.Form("txtDateFU")) & "'"
					End If
					If Len(Request.Form("txtDateStartWU"))=0 Then
						strSQL = strSQL & ", DateStartWU = Null"
					Else
						strSQL = strSQL & ", DateStartWU = '"& Cstr(Request.Form("txtDateStartWU")) & "'"
					End If
					If Len(Request.Form("txtLocalCLFaxDate"))=0 Then
						strSQL = strSQL & ", LocalCLFaxDate = Null"
					Else
						strSQL = strSQL & ", LocalCLFaxDate = '"& Cstr(Request.Form("txtLocalCLFaxDate")) & "'"
					End If
					If Len(Request.Form("txtCommitteeDate"))=0 Then
						strSQL = strSQL & ", CommitteeDate = Null"
					Else
						strSQL = strSQL & ", CommitteeDate = '"& Cstr(Request.Form("txtCommitteeDate")) & "'"
					End If
					If Len(Request.Form("txtCLSentDate"))=0 Then
						strSQL = strSQL & ", CLSentDate = Null"
					Else
						strSQL = strSQL & ", CLSentDate = '"& Cstr(Request.Form("txtCLSentDate")) & "'"
					End If
					If Len(Request.Form("txtDateWUScheduleToPatient"))=0 Then
						strSQL = strSQL & ", DateWUScheduleToPatient = Null"
					Else
					strSQL = strSQL & ", DateWUScheduleToPatient = '"& Cstr(Request.Form("txtDateWUScheduleToPatient")) & "'"
					End If
					If Len(Request.Form("txtDateWUScheduleToMD"))=0 Then
						strSQL = strSQL & ", DateWUScheduleToMD = Null"
					Else
					strSQL = strSQL & ", DateWUScheduleToMD = '"& Cstr(Request.Form("txtDateWUScheduleToMD")) & "'"
					End If

					strSQL = strSQL & ", LocalMDForTestsID = '"& Cstr(Request.Form("txtLocalMDForTestsID")) & "'"



					'Set the Where clause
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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LungPatientStatus = '"& Cstr(Request.Form("txtPatientStatus")) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from PreTxLungClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then

								'Start building the SQL string
								strInsert = "Insert into PreTxLungClinical (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

								'Create the command object
								Set objCmd = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								Set objCmd.ActiveConnection = oConn
								objCmd.CommandText = strInsert
								objCmd.CommandType = adCmdText

								'Execute the command
								objCmd.Execute
								'Close and dereference database objects
								Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing
					Set rs = oConn.Execute(studySel)
					Do While Not rs.EOF
					  studyId = rs("StudyID")
					  If Len(Request.Form("txtStudy"&studyId)) = 0 Then
					    oConn.Execute("INSERT INTO LungAdditionalStudiesDel SELECT * FROM LungAdditionalStudies WHERE ReferralID = " & Request.QueryString("Referral") & " AND StudyID = " & studyId)
					    oConn.Execute("DELETE FROM LungAdditionalStudies WHERE ReferralID = " & Request.QueryString("Referral") & " AND StudyID = " & studyId)
					  Else
					    chg = False
						strSQL = "UPDATE LungAdditionalStudies SET "
						strSQL = strSQL & "Study = '"& Request.Form("txtStudy"&studyId)&"'"
						If Request.Form("txtStudy"&studyId) <> Request.Form("oldStudy"&studyId) Then chg = True

						If Request.Form("txtStudy"&studyId) = "Other" And Len(Request.Form("txtOther"&studyId)) > 0 Then
							strSQL = strSQL & ",Other = '" & newstr(Request.Form("txtOther"&studyId)) & "'"
						Else
							strSQL = strSQL & ",Other = Null"
						End If
						If Request.Form("txtOther"&studyId) <> Request.Form("oldOther"&studyId) Then chg = True

						If Len(Request.Form("txtDate"&studyId)) = 0 Then
							strSQL = strSQL & ",StudyDate = Null"
						Else
							strSQL = strSQL & ",StudyDate = '" & Request.Form("txtDate"&studyId) & "'"
						End If
						If Request.Form("txtDate"&studyId) <> Request.Form("oldDate"&studyId) Then chg = True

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

						strSQL = strSQL & ",Findings = '"& Cstr(newstr(Request.Form("txtFindings"&studyId)))&"'"
						If Request.Form("txtFindings"&studyId) <> Request.Form("oldFindings"&studyId) Then chg = True

						strSQL = strSQL & ",Comments = '"& Cstr(newstr(Request.Form("txtComments"&studyId)))&"'"
						If Request.Form("txtComments"&studyId) <> Request.Form("oldComments"&studyId) Then chg = True

						If chg Then strSQL = strSQL & ",UpdDate = '" & Now() & "',UpdUser = '" & Session("user_id") & "'"

						strSQL = strSQL & " Where StudyID = " & studyId
						oConn.Execute(strSQL)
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
						strInsert = strInsert & ", StudyDate"
						If Len(Request.Form("txtNewDate")) = 0 Then
							strValues = strValues &",Null "
						Else
							strValues = strValues &",'" & Request.Form("txtNewDate")&"' "
						End If
						If Request.Form("txtNewStudyNeeded")=1 Then
							strInsert = strInsert & ", StudyNeeded"
							strValues = strValues &", '1' "
						End If
						If Request.Form("txtNewLocationLocal")=1 Then
							strInsert = strInsert & ", LocationLocal"
							strValues = strValues &", '1' "
						End If
						strInsert = strInsert & ", Findings"
						strValues = strValues &",'" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "
						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "
						strInsert = strInsert & ", UpdDate"
						strValues = strValues &", '" & Now() & "'"
						strInsert = strInsert & ", UpdUser"
						strValues = strValues &", '" & Session("user_id") & "'"
						oConn.Execute(strInsert &") "& strValues &")")
					End If
				End If

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from WorkupLung Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from PreTxLungClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into PreTxLungClinical (ReferralID, PatientID) Values (" &CStr(Request.QueryString("Referral")) & ", " &CStr(Request.QueryString("ID")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If
					oRS1.Close
					Set oRS1 = Nothing
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="30%"><form action="wuPerReferral1.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								<%If FullAccess then%>
								<input type=reset name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<input onclick = "window.print();" value="Print" type="button"/>
								<%End If%>
							</td>
							<td width="30%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td width="30%"><p>Referral date: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr>
					<%If Request.Form("Action") = "Update" Then Response.Write "<div align=center><font color=purple><b>Save Successful!</b></font></div>"%>
					<Table border=0 cellpadding="1" cellspacing="0">
						<tr><td><b>Patient Status:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from LungPatientStatus order by status", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS2("LungPatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							%>
							</select>
							</td>
						</tr>
						<tr>
							<td><b>Workup Type:</font></td>
							<td><input type=radio name=txtWUType value=F <%If objRS("WUType") = "F" Then Response.Write "checked"%>>Full
							<input type=radio name=txtWUType value=P <%If objRS("WUType") = "P" Then Response.Write "checked"%>>Partial</td>
						</tr>
						<tr>
							<td><b>Reasons for Partial Workup:</td>
							<td><input type=checkbox name="txtReasonIns" value=1 <%if objRS("ReasonIns") then Response.Write "CHECKED"%>>Insurance
							<input type=checkbox name="txtReasonMedCard" value=1 <%if objRS("ReasonMedCard") then Response.Write "CHECKED"%>>Medical (Cardiac)
							<input type=checkbox name="txtReasonMedLiver" value=1 <%if objRS("ReasonMedLiver") then Response.Write "CHECKED"%>>Medical (Liver)
							<input type=checkbox name="txtReasonMedEsoph" value=1 <%if objRS("ReasonMedEsoph") then Response.Write "CHECKED"%>>Medical (Esophageal)
							<input type=checkbox name="txtReasonCaregiver" value=1 <%if objRS("ReasonCaregiver") then Response.Write "CHECKED"%>>Caregivers
							<input type=checkbox name="txtReasonPsych" value=1 <%if objRS("ReasonPsych") then Response.Write "CHECKED"%>>Psych
							&nbsp;Other:<input type=text name="txtReasonOther" size=20 maxlength=50 value="<%=objRS("ReasonOther")%>"
							</td>
						</tr>
						<tr>
							<td><b>Nutritional Status:</font></td>
							<td><input type=radio name=txtNutStat value=L <%If objRS("NutStat") = "L" Then Response.Write "checked"%>>Low BMI
							<input type=radio name=txtNutStat value=H <%If objRS("NutStat") = "H" Then Response.Write "checked"%>>High BMI</td>
						</tr>
						<tr>
							<td><b>Full Workup Begin Date:</td>
							<td><input type=text name="txtDateStartWU" size=10 onBlur="validate_date(this,'FU Date')" maxlength=10 value="<%=objRS("DateStartWU")%>" ID="Text236">&nbsp;
							<input type=checkbox name="txtLocationLocalUW" value=1 <%if objRS("LocationLocalUW") then Response.Write "CHECKED"%>>Local+UW
							<input type=checkbox name="txtLocationUW" value=1 <%if objRS("LocationUW") then Response.Write "CHECKED"%>>UW
							</td>
						</tr>
						<tr>
							<td><b>Local Checklist Faxed Date:</td>
							<td><input type=text name="txtLocalCLFaxDate" size=10 onBlur="validate_date(this,'FU Date')" maxlength=10 value="<%=objRS("LocalCLFaxDate")%>" ID="Text236"></td>
						</tr>
						</table>
						<Table border=1 cellpadding="0" cellspacing="0" style="font:10pt Arial">
							<tr>
								<td bgcolor="#dbdbdb" align="center">UW</font></td>
								<td bgcolor="#dbdbdb" align="center">Local</font></td>
								<td bgcolor="#dbdbdb" align="center">Study</font></td>
								<td bgcolor="#dbdbdb" align="center">Date</font></td>
								<td bgcolor="#dbdbdb" align="center">Findings</td>
								<td bgcolor="#dbdbdb" align="center">Comments</td>
							</tr>
							<tr valign=top bgcolor=#E0FFFF>
								<td align="center"><input type=checkbox name=txtNewStudyNeeded value=1></td>
								<td align="center"><input type=checkbox name=txtNewLocationLocal value=1></td>
								<td><Select name=txtNewStudy onchange="DropDownChanged(this.value,'txtNewOther')">
								<Option>
								<%Set rs = oConn.Execute("SELECT * FROM LungStudy ORDER BY Replace(Study,'Other','zzOther')")
								Do While Not rs.EOF
									Response.Write "<Option value='"&rs(0)&"'>"&rs(0)&"</Option>"
									rs.MoveNext
								Loop
								rs.Close
								Set rs = Nothing%>
								</Select><br>
								<input type=text name=txtNewOther maxlength=50 size=25 id=txtNewOther style=display:none></td>
								<td><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
								<td><textarea style="font:10pt Arial" rows=4 cols=60 name=txtNewFindings></textarea></td>
								<td><textarea style="font:10pt Arial" rows=4 cols=50 name=txtNewComments></textarea></td>
							</tr>
							<%
							If objRS2("Gender") = "M" Then
								cnt = 0
								lab = Split(getLab("PSA",162),"|")
								For Each val in lab
							  		If cnt = 0 Then
							  			psaResult = Trim(val)
							  		Else
							  			psaDate = FormatDateTime(val,vbShortDate)
							  		End If
							  		cnt = cnt + 1
								Next
								If Len(psaDate) > 0 Then
									Set rs = oConn.Execute("SELECT * FROM LungAdditionalStudies" & _
									" WHERE ReferralID = " & Request.QueryString("Referral") & _
									" AND Study = 'PSA'" & _
									" AND StudyDate = '" & psaDate & "'")
									If rs.EOF Then
										oConn.Execute("INSERT INTO LungAdditionalStudies (ReferralID,Study,StudyDate,Findings)" & _
										" VALUES (" & Request.QueryString("Referral") & ",'PSA','" & psaDate & "','" & Replace(psaResult,"'","''") & "')")
									Else
										oConn.Execute("UPDATE LungAdditionalStudies SET" & _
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
								Set rs = oConn.Execute("SELECT * FROM LungAdditionalStudies" & _
								" WHERE ReferralID = " & Request.QueryString("Referral") & _
								" AND Study = 'Quantiferon Gold'" & _
								" AND StudyDate = '" & quanDate & "'")
								If rs.EOF Then
									oConn.Execute("INSERT INTO LungAdditionalStudies (ReferralID,Study,StudyDate,Findings)" & _
									" VALUES (" & Request.QueryString("Referral") & ",'Quantiferon Gold','" & quanDate & "','" & Replace(quanResult,"'","''") & "')")
								Else
									oConn.Execute("UPDATE LungAdditionalStudies SET" & _
									" Findings = '" & Replace(quanResult,"'","''") & "'" & _
									" WHERE ReferralID = " & Request.QueryString("Referral") & _
									" AND Study = 'Quantiferon Gold'" & _
									" AND StudyDate = '" & quanDate & "'")
								End If
								rs.Close
								Set rs = Nothing
							End If
							Set rs = oConn.Execute("SELECT distinct a.Study" & _
							" FROM LungStudy a" & _
							" WHERE a.wuSeq is not null" & _
							" AND NOT EXISTS (SELECT b.Study FROM LungAdditionalStudies b WHERE a.Study = b.Study AND b.ReferralID = " & Request.QueryString("Referral") & ")")
							Do While Not rs.EOF
								oConn.Execute("Insert into LungAdditionalStudies (ReferralID,Study) Values (" & Request.QueryString("Referral") & ",'" & rs("Study") & "')")
								rs.MoveNext
							Loop
							rs.Close
							Set rs = Nothing
							Set rs = oConn.Execute(studySel)
							Do While Not rs.EOF%>
								<tr valign=top>
								<td align="center"><input type=checkbox name="txtStudyNeeded<%=rs("StudyID")%>" value=1 <%If rs("StudyNeeded") Then Response.Write "CHECKED"%>>
								<input type=hidden name="oldStudyNeeded<%=rs("StudyID")%>" value="<%=rs("StudyNeeded")%>"></td>
								<td align="center"><input type=checkbox name="txtLocationLocal<%=rs("StudyID")%>" value=1 <%If rs("LocationLocal") Then Response.Write "CHECKED"%>>
								<input type=hidden name="oldLocationLocal<%=rs("StudyID")%>" value="<%=rs("LocationLocal")%>"></td>
								<td><Select name="txtStudy<%=rs("StudyID")%>" onchange="DropDownChanged(this.value,'txtOther<%=rs("StudyID")%>')">
								<Option>
								<%Set rs1 = oConn.Execute("SELECT * FROM LungStudy ORDER BY Replace(Study,'Other','zzOther')")
								Do While Not rs1.EOF
									Response.Write "<Option value='"&rs1(0)&"'"
									If rs("Study") = rs1(0) Then Response.Write " Selected"
									Response.Write ">"&rs1(0)&"</Option>"
									rs1.MoveNext
								Loop
								rs1.Close
								Set rs1 = Nothing%>
								</Select><input type=hidden name="oldStudy<%=rs("StudyID")%>" value="<%=rs("Study")%>"><br>
								<input type=text name="txtOther<%=rs("StudyID")%>" maxlength=50 size=25 value="<%=rs("Other")%>" id="txtOther<%=rs("StudyID")%>"
								<%If rs("Study")<>"Other" Then Response.Write " style=display:none"%>
								><input type=hidden name="oldOther<%=rs("StudyID")%>" value="<%=rs("Other")%>"></td>
								<td><input type=text name="txtDate<%=rs("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=rs("StudyDate")%>">
								<input type=hidden name="oldDate<%=rs("StudyID")%>" value="<%=rs("StudyDate")%>"></td>
								<td><textarea style="font:10pt Arial" rows=4 cols=60 name="txtFindings<%=rs("StudyID")%>"><%=rs("Findings")%></textarea>
								<input type=hidden name="oldFindings<%=rs("StudyID")%>" value="<%=rs("Findings")%>"></td>
								<%If rs("Study") = "HeartCath" Then%>
									<td><Select name="txtComments<%=rs("StudyID")%>">
									<Option>
									<Option<%If rs("Comments") = "Right" Then Response.Write " selected"%>>Right
									<Option<%If rs("Comments") = "Left" Then Response.Write " selected"%>>Left
									<Option<%If rs("Comments") = "Right/Left" Then Response.Write " selected"%>>Right/Left
									</Select></td>
								<%ElseIf rs("Study") = "Labs at end of Evaluation" And Len(Trim(rs("Findings"))) = 0 And Len(Trim(rs("Comments"))) = 0 Then%>
									<td><textarea style="font:10pt Arial" rows=4 cols=50 name="txtComments<%=rs("StudyID")%>">[VBG, HLA Update, Second ABO, BMP, CMP, CBC and/or Vitamin D
Sputum Culture: CF or non CF, bacterial, fungal and AFB]
									</textarea></td>
								<%Else%>
									<td><textarea style="font:10pt Arial" rows=4 cols=50 name="txtComments<%=rs("StudyID")%>"><%=rs("Comments")%></textarea></td>
								<%End If%>
								<input type=hidden name="oldComments<%=rs("StudyID")%>" value="<%=rs("Comments")%>">
								</tr>
								<%rs.MoveNext
							Loop
							rs.Close
							Set rs = Nothing
							%>
						</table>
						<%If FullAccess then%>
							<input type=reset name=btnSubmit value="Save" ID="Submit3">
						<%End If%>
						<table border=1 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td bgcolor="#dbdbdb">Needed</td>
							<td  align="center" bgcolor="#dbdbdb">Consult</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Scheduled Date</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Scheduled Time</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Scheduled with</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Received Date</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">RN Reviewed Date</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Comments</td>
							<td></td>
						</tr>



						<tr>
							<td  align="center" ><input type=checkbox name=txtSocialWorkNA value=1 <% If objRS("SocialWorkNA") Then Response.Write "CHECKED"%> ID="Checkbox3">
												</td>
							<td bgcolor="#dbdbdb">Social Work </td>
							<td ></td>
							<td  align="center"><input type=text name=txtSocialWorkDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SocialWorkDate")%>" ID="Text187"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtSocialWorkTime size=9 value="<%=objRS("SocialWorkTime")%>" ID="Text222"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtSocialWorkWith size=19 value="<%=objRS("SocialWorkWith")%>" ID="Text247"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtSocialWorkReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SocialWorkReceivedDate")%>" ID="Text188"></td>
							<td ></td>
							<td align="center">
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from LungEmployees where Job='Nurse' Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSNurse.MoveFirst%>
							<select name=cboSocialWorkID ID="Select62">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("SocialWorkID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							%>
							</select>

							<input type=text name=txtSocialWorkReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SocialWorkReviewedDate")%>" ID="Text189"></td>
							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtSocialWorkNote ID="Textarea63"><%=objRS("SocialWorkNote")%></textarea></td>

						</tr>
						<tr>
							<td  align="center" > <input type=checkbox name=txtFinNA value=1 <% If objRS("FinNA") Then Response.Write "CHECKED"%> ID="Checkbox2">
												</td>
							<td >Finance</td>
							<td ></td>
							<td  align="center"><input type=text name=txtFinDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("FinDate")%>" ID="Text184"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtFinTime size=9 value="<%=objRS("FinTime")%>" ID="Text223"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtFinWith size=19 value="<%=objRS("FinWith")%>" ID="Text248"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtFinReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("FinReceivedDate")%>" ID="Text185"></td>
							<td ></td>
							<td align="center">
							<%objRSNurse.MoveFirst%>
							<select name=cboFinID ID="Select61">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("FinID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							%>
							</select>
							<input type=text name=txtFinReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("FinReviewedDate")%>" ID="Text186"></td>
							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtFinNote ID="Textarea62"><%=objRS("FinNote")%></textarea></td>
						</tr>
						<tr>
							<td  align="center" ><input type=checkbox name=txtNutritionNA value=1 <% If objRS("NutritionNA") Then Response.Write "CHECKED"%>>
											</td>
							<td bgcolor="#dbdbdb">Nutrition</td>
							<td ></td>
							<td  align="center"><input type=text name=txtNutritionDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("NutritionDate")%>"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtNutritionTime size=9 value="<%=objRS("NutritionTime")%>" ID="Text224"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtNutritionWith size=19 value="<%=objRS("NutritionWith")%>" ID="Text249"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtNutritionReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("NutritionReceivedDate")%>"></td>
							<td ></td>
							<td align="center">
							<%objRSNurse.MoveFirst%>
							<select name=cboNutritionID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("NutritionID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							%>
							</select>
							<input type=text name=txtNutritionReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("NutritionReviewedDate")%>"></td>
							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtNutritionNote><%=objRS("NutritionNote")%></textarea></td>


						</tr>
						<tr>
							<td  align="center" > <input type=checkbox name=txtThoSurgNA value=1 <% If objRS("ThoSurgNA") Then Response.Write "CHECKED"%>>
												</td>
							<td>CT Surgery</td>
							<td ></td>
							<td  align="center"><input type=text name=txtThoSurgDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ThoSurgDate")%>"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtThoSurgTime size=9  value="<%=objRS("ThoSurgTime")%>" ID="Text225"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtThoSurgWith size=19  value="<%=objRS("ThoSurgWith")%>" ID="Text250"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtThoSurgReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ThoSurgReceivedDate")%>"></td>
							<td ></td>
							<td align="center">
							<%objRSNurse.MoveFirst%>
							<select name=cboThoSurgID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("ThoSurgID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							%>
							</select>
							<input type=text name=txtThoSurgReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ThoSurgReviewedDate")%>"></td>

							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtThoSurgNote><%=objRS("ThoSurgNote")%></textarea></td>


						</tr>

						<tr>
							<td  align="center" ><input type=checkbox name=txtOsteoNA value=1 <% If objRS("OsteoNA") Then Response.Write "CHECKED"%>>
												</td>
							<td bgcolor="#dbdbdb">Osteoporosis Clinic</td>
							<td ></td>
							<td  align="center"><input type=text name=txtOsteoDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("OsteoDate")%>"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtOsteoTime size=9  value="<%=objRS("OsteoTime")%>" ID="Text226"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtOsteoWith size=19  value="<%=objRS("OsteoWith")%>" ID="Text251"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtOsteoReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("OsteoReceivedDate")%>"></td>
							<td ></td>
							<td align="center">
							<%objRSNurse.MoveFirst%>
							<select name=cboOsteoID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("OsteoID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							%>
							</select>
							<input type=text name=txtOsteoReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("OsteoReviewedDate")%>"></td>
							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtOsteoNote><%=objRS("OsteoNote")%></textarea></td>
						</tr>
							<tr>
							<td  align="center" ><input type=checkbox name=txtRePulmNA value=1 <% If objRS("RePulmNA") Then Response.Write "CHECKED"%> ID="Checkbox1">
												</td>
							<td >Return to Pulm Clinic</td>
							<td ></td>
							<td  align="center"><input type=text name=txtRePulmDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RePulmDate")%>" ID="Text181"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtRePulmTime size=9  value="<%=objRS("RePulmTime")%>" ID="Text227"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtRePulmWith size=19  value="<%=objRS("RePulmWith")%>" ID="Text252"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtRePulmReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RePulmReceivedDate")%>" ID="Text182"></td>
							<td ></td>
							<td align="center">
							<%objRSNurse.MoveFirst%>
							<select name=cboRePulmID ID="Select60">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("RePulmID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							%>
							</select>
							<input type=text name=txtRePulmReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RePulmReviewedDate")%>" ID="Text183"></td>
							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtRePulmNote ID="Textarea61"><%=objRS("RePulmNote")%></textarea></td>
						</tr>

						<tr>
							<td  align="center" ><input type=checkbox name=txtClassNA value=1 <% If objRS("ClassNA") Then Response.Write "CHECKED"%> ID="Checkbox4">
												</td>
							<td bgcolor="#dbdbdb">Transplant Class</td>
							<td ></td>
							<td  align="center"><input type=text name=txtClassDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClassDate")%>" ID="Text190"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtClassTime size=9 value="<%=objRS("ClassTime")%>" ID="Text228"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtClassWith size=19 value="<%=objRS("ClassWith")%>" ID="Text253"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtClassReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClassReceivedDate")%>" ID="Text191"></td>
							<td ></td>
							<td align="center">
							<%objRSNurse.MoveFirst%>
							<select name=cboClassID ID="Select63">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("ClassID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							%>
							</select>
							<input type=text name=txtClassReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClassReviewedDate")%>" ID="Text192"></td>
							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtClassNote ID="Textarea64"><%=objRS("ClassNote")%></textarea></td>
						</tr>
						<tr>
							<td  align="center" ><input type=checkbox name=txtOtherNA value=1 <% If objRS("OtherNA") Then Response.Write "CHECKED"%> ID="Checkbox133">
												</td>
							<td bgcolor="#dbdbdb"><input type=text name=txtOtherConsult size=9 value="<%=objRS("otherConsult")%>" ></td>
							<td ></td>
							<td  align="center"><input type=text name=txtOtherDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("OtherDate")%>" ID="Text205"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtOtherTime size=9 value="<%=objRS("OtherTime")%>" ></td>
							<td ></td>
							<td  align="center"><input type=text name=txtOtherWith size=19 value="<%=objRS("OtherWith")%>" ID="Text254"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtOtherReceivedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("OtherReceivedDate")%>" ID="Text230"></td>
							<td ></td>
							<td align="center">
							<%objRSNurse.MoveFirst%>
							<select name=cboOtherID ID="Select64">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("OtherID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing
							%>
							</select>
							<input type=text name=txtOtherReviewedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("OtherReviewedDate")%>" ID="Text231"></td>
							<td ></td>
							<td ><textarea rows=2 cols=45 name=txtOtherNote ><%=objRS("OtherNote")%></textarea></td>
						</tr>

					</table>

					<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							%>
					<br><table border=0 cellpadding="1" cellspacing="0">
					<tr valign=top><td><b>Workup Comments:</td><td><textarea rows=3 cols=50 name=txtWUComments><%=objRS("WUComments")%></textarea></td></tr>
					</table>
					<b>Date Checklist Sent to PC:</b> <input type=text name=txtCLSentDate onBlur="validate_date(this,'Date Checklist Sent to PC')" maxlength=10 size=9 value="<%=objRS("CLSentDate")%>">
					<br><b>Letter to provider</b>
					<select name=txtLocalMDForTestsID >
					<option></option>
					<%
					'Loop through the recordset adding each physician to the combo box
					Do While Not objRS1.EOF
					%>
					<option value="<%=objRS1("PhysicianID")%>" <% If objRS("LocalMDForTestsID")=objRS1("PhysicianID") Then Response.Write "Selected"%> >
					<%=objRS1("LName")%>, <%=objRS1("FName")%></option>
					<%
					objRS1.MoveNext
					Loop

					'Close and dereference database objects
					objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
					%>
					</select>
					<b>to request local workup sent on</b> <input type=text name=txtDateWUScheduleToPatient onBlur="validate_date(this,'Committee Date')" maxlength=10 size=9 value="<%=objRS("DateWUScheduleToPatient")%>" ID="Text193"> <a href="../reports/letterWorkupSchedule.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Letter</a>
					<br><b>Letter to patient to notify of tests/consults schedule sent on</b> <input type=text name=txtDateWUScheduleToMD onBlur="validate_date(this,'Committee Date')" maxlength=10 size=9 value="<%=objRS("DateWUScheduleToMD")%>" ID="Text255"> <a href="../reports/letterWorkupSchedulePatient.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Letter</a>
					<br><b>Committee Date:</b> <input type=text name=txtcommitteeDate onBlur="validate_date(this,'Committee Date')" maxlength=10 size=9 value="<%=objRS("CommitteeDate")%>" >
					<a href="../reports/listCommitteeSchedule.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report"> Preview Committee Schedule</a>

						<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><%If FullAccess then%>
								<input type=reset name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<input onclick = "window.print();" value="Print" type="button"/>
								<%End If%>
								</form></td>
						</tr>
					</table>


				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing


		End If

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		oConn.Close
		Set oConn = Nothing
		conn_mind.Close
		Set conn_mind = Nothing
		conn_mindh.Close
		Set conn_mindh = Nothing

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
            		Set rs = oConn.Execute("SELECT DISTINCT LabDate,LabValue" & _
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
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>



