<%Option Explicit%>
<html>
	<head>
	<title>MAX-Lung Pre-Consult</title>
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	<script language="javascript">
	function DropDownChanged(objValue,objId) {
  		if (objValue == "CF") {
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
					<table border="0" cellpadding="1" cellspacing="0" style="font:10pt Arial" width=800 bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995">
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&objRS2("MiddleName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995">
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995">
								<b>U<%=Replace(objRS2("HospitalNum"),"-","")%>&nbsp;&nbsp;&nbsp;DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing




' *******************************************************************************************************
' * Step1: Display the workup of a selected Lung Recipient and Donor from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Outside Tx"  Then
				If Request.Form("Action") = "Update" Then
					adCmdText = 1
					strSQL = "UPDATE WorkupLung SET"
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ",Dx = '"&Request.Form("Dx")&"'"
					strSQL = strSQL & ",CFLTxRefRcvd = '"&Request.Form("CFLTxRefRcvd")&"'"
					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & ", NurseCoordID = Null"
					Else
						strSQL = strSQL & ", NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
					End If
					strSQL = strSQL & ", Via = '" &Cstr(Request.Form("txtVia")) & "'"
					If Len(Request.Form("cboEmployeeID"))=0 Then
						strSQL = strSQL & ", EmployeeID = Null "
					Else strSQL = strSQL & ", EmployeeID = " &Cstr(Request.Form("cboEmployeeID")) & " "
					End If
					strSQL = strSQL & ", ReferralReason = '" &Cstr(newstr(Request.Form("txtReason"))) & "'"
					strSQL = strSQL & ", Comments = '" &Cstr(newstr(Request.Form("txtComments"))) & "'"
					If Len(Request.Form("txtRNConsultDate"))=0 Then
						strSQL = strSQL & ", RNConsultDate = Null"
					Else
					strSQL = strSQL & ", RNConsultDate = '"& Cstr(Request.Form("txtRNConsultDate")) & "'"
					End If
					If Len(Request.Form("cboRNConsultID"))=0 Then
						strSQL = strSQL & ", RNConsultID = Null"
					Else
					strSQL = strSQL & ", RNConsultID = " &Cstr(Request.Form("cboRNConsultID")) & " "
					End If
					strSQL = strSQL & ", RNConsultNote = '" &Cstr(newstr(Request.Form("txtRNConsultNote"))) & "' "

					If Len(Request.Form("txtPCCConsultDate"))=0 Then
						strSQL = strSQL & ", PCCConsultDate = Null"
					Else
					strSQL = strSQL & ", PCCConsultDate = '"& Cstr(Request.Form("txtPCCConsultDate")) & "'"
					End If
					If Len(Request.Form("cboPCCConsultID"))=0 Then
						strSQL = strSQL & ", PCCConsultID = Null"
					Else
					strSQL = strSQL & ", PCCConsultID = " &Cstr(Request.Form("cboPCCConsultID")) & " "
					End If
					strSQL = strSQL & ", PCCConsultNote = '" &Cstr(newstr(Request.Form("txtPCCConsultNote"))) & "' "

					If Len(Request.Form("txtClinicDate"))=0 Then
						strSQL = strSQL & ", ClinicDate = Null"
					Else
					strSQL = strSQL & ", ClinicDate = '"& Cstr(Request.Form("txtClinicDate")) & "'"
					End If
					If Len(Request.Form("txtClinicAppointDate"))=0 Then
						strSQL = strSQL & ", ClinicAppointDate = Null"
					Else
					strSQL = strSQL & ", ClinicAppointDate = '"& Cstr(Request.Form("txtClinicAppointDate")) & "'"
					End If
					strSQL = strSQL & ", ClinicAppointStart = '"& Cstr(Request.Form("txtClinicAppointStart")) & "'"


					If Len(Request.Form("cboClinicID"))=0 Then
						strSQL = strSQL & ", ClinicID = Null"
					Else
					strSQL = strSQL & ", ClinicID = " &Cstr(Request.Form("cboClinicID")) & " "
					End If
					strSQL = strSQL & ", ClinicNote = '" &Cstr(newstr(Request.Form("txtClinicNote"))) & "' "
					If Len(Request.Form("txtRegDate"))=0 Then
						strSQL = strSQL & ", RegDate = Null"
					Else
					strSQL = strSQL & ", RegDate = '"& Cstr(Request.Form("txtRegDate")) & "'"
					End If
					If Len(Request.Form("cboRegID"))=0 Then
						strSQL = strSQL & ", RegID = Null"
					Else
					strSQL = strSQL & ", RegID = " &Cstr(Request.Form("cboRegID")) & " "
					End If
					strSQL = strSQL & ", RegNote = '" &Cstr(newstr(Request.Form("txtRegNote"))) & "' "

					If Len(Request.Form("txtAuthDate"))=0 Then
						strSQL = strSQL & ", AuthDate = Null"
					Else
						strSQL = strSQL & ", AuthDate = '"& Cstr(Request.Form("txtAuthDate")) & "'"
					End If
					If Len(Request.Form("txtAuthObtained"))=0 Then
						strSQL = strSQL & ", AuthObtained = Null"
					Else
						strSQL = strSQL & ", AuthObtained = '"& Cstr(Request.Form("txtAuthObtained")) & "'"
					End If
					If Len(Request.Form("cboAuthID"))=0 Then
						strSQL = strSQL & ", AuthID = Null"
					Else
						strSQL = strSQL & ", AuthID = " &Cstr(Request.Form("cboAuthID")) & " "
					End If
					strSQL = strSQL & ", AuthNote = '" &Cstr(newstr(Request.Form("txtAuthNote"))) & "' "

					If Len(Request.Form("txtMDLetterDate"))=0 Then
						strSQL = strSQL & ", MDLetterDate = Null"
					Else
					strSQL = strSQL & ", MDLetterDate = '"& Cstr(Request.Form("txtMDLetterDate")) & "'"
					End If
					If Len(Request.Form("cboMDLetterID"))=0 Then
						strSQL = strSQL & ", MDLetterID = Null"
					Else
					strSQL = strSQL & ", MDLetterID = " &Cstr(Request.Form("cboMDLetterID")) & " "
					End If
					strSQL = strSQL & ", MDLetterNote = '" &Cstr(newstr(Request.Form("txtMDLetterNote"))) & "' "

					If Len(Request.Form("txtMDsLetterDate"))=0 Then
						strSQL = strSQL & ", MDsLetterDate = Null"
					Else
					strSQL = strSQL & ", MDsLetterDate = '"& Cstr(Request.Form("txtMDsLetterDate")) & "'"
					End If
					If Len(Request.Form("cboMDsLetterID"))=0 Then
						strSQL = strSQL & ", MDsLetterID = Null"
					Else
					strSQL = strSQL & ", MDsLetterID = " &Cstr(Request.Form("cboMDsLetterID")) & " "
					End If
					strSQL = strSQL & ", MDsLetterNote = '" &Cstr(newstr(Request.Form("txtMDsLetterNote"))) & "' "

					If Len(Request.Form("txtPatVHLetterDate"))=0 Then
						strSQL = strSQL & ", PatVHLetterDate = Null"
					Else
						strSQL = strSQL & ", PatVHLetterDate = '"& Cstr(Request.Form("txtPatVHLetterDate")) & "'"
					End If
					If Len(Request.Form("cboPatVHLetterID"))=0 Then
						strSQL = strSQL & ", PatVHLetterID = Null"
					Else
						strSQL = strSQL & ", PatVHLetterID = " &Cstr(Request.Form("cboPatVHLetterID")) & " "
					End If
					If Len(Request.Form("txtPatPEFormDate"))=0 Then
						strSQL = strSQL & ", PatPEFormDate = Null"
					Else
						strSQL = strSQL & ", PatPEFormDate = '"& Cstr(Request.Form("txtPatPEFormDate")) & "'"
					End If
					If Len(Request.Form("cboPatPEFormID"))=0 Then
						strSQL = strSQL & ", PatPEFormID = Null"
					Else
						strSQL = strSQL & ", PatPEFormID = " &Cstr(Request.Form("cboPatPEFormID")) & " "
					End If

					If Len(Request.Form("txtRecordsRNDate"))=0 Then
						strSQL = strSQL & ", RecordsRNDate = Null"
					Else
					strSQL = strSQL & ", RecordsRNDate = '"& Cstr(Request.Form("txtRecordsRNDate")) & "'"
					End If
					If Len(Request.Form("cboRecordsRNID"))=0 Then
						strSQL = strSQL & ", RecordsRNID = Null"
					Else
					strSQL = strSQL & ", RecordsRNID = " &Cstr(Request.Form("cboRecordsRNID")) & " "
					End If
					strSQL = strSQL & ", RecordsRNNote = '" &Cstr(newstr(Request.Form("txtRecordsRNNote"))) & "' "


					If Len(Request.Form("txtFaxRNPlanDate"))=0 Then
						strSQL = strSQL & ", FaxRNPlanDate = Null"
					Else
					strSQL = strSQL & ", FaxRNPlanDate = '"& Cstr(Request.Form("txtFaxRNPlanDate")) & "'"
					End If
					If Len(Request.Form("cboFaxRNPlanID"))=0 Then
						strSQL = strSQL & ", FaxRNPlanID = Null"
					Else
					strSQL = strSQL & ", FaxRNPlanID = " &Cstr(Request.Form("cboFaxRNPlanID")) & " "
					End If
					strSQL = strSQL & ", FaxRNPlanNote = '" &Cstr(newstr(Request.Form("txtFaxRNPlanNote"))) & "' "

					If Request.Form("txtAcknowNeedDemo")=1 Then
					strSQL = strSQL & ", AcknowNeedDemo = 1 "
					Else strSQL = strSQL & ", AcknowNeedDemo = 0 "
					End If
					If Request.Form("txtAcknowNeedNPI")=1 Then
					strSQL = strSQL & ", AcknowNeedNPI = 1 "
					Else strSQL = strSQL & ", AcknowNeedNPI = 0 "
					End If
					If Request.Form("txtAcknowNeedDx")=1 Then
					strSQL = strSQL & ", AcknowNeedDx = 1 "
					Else strSQL = strSQL & ", AcknowNeedDx = 0 "
					End If
					If Request.Form("txtAcknowNeedNotes")=1 Then
					strSQL = strSQL & ", AcknowNeedNotes = 1 "
					Else strSQL = strSQL & ", AcknowNeedNotes = 0 "
					End If
					If Request.Form("txtAcknowNeedPFTs")=1 Then
					strSQL = strSQL & ", AcknowNeedPFTs = 1 "
					Else strSQL = strSQL & ", AcknowNeedPFTs = 0 "
					End If
					If Request.Form("txtAcknowNeedChestCT")=1 Then
					strSQL = strSQL & ", AcknowNeedChestCT = 1 "
					Else strSQL = strSQL & ", AcknowNeedChestCT = 0 "
					End If
					If Request.Form("txtAcknowNeedCardiacStudies")=1 Then
					strSQL = strSQL & ", AcknowNeedCardiacStudies = 1 "
					Else strSQL = strSQL & ", AcknowNeedCardiacStudies = 0 "
					End If
					If Request.Form("txtAcknowNeedRCath")=1 Then
					strSQL = strSQL & ", AcknowNeedRCath = 1 "
					Else strSQL = strSQL & ", AcknowNeedRCath = 0 "
					End If
					If Request.Form("txtAcknowNeedLCath")=1 Then
					strSQL = strSQL & ", AcknowNeedLCath = 1 "
					Else strSQL = strSQL & ", AcknowNeedLCath = 0 "
					End If
					If Request.Form("txtAcknowNeedNone")=1 Then
					strSQL = strSQL & ", AcknowNeedNone= 1 "
					Else strSQL = strSQL & ", AcknowNeedNone= 0 "
					End If
					If Request.Form("txtAcknowNeedLVRS")=1 Then
					strSQL = strSQL & ", AcknowNeedLVRS= 1 "
					Else strSQL = strSQL & ", AcknowNeedLVRS= 0 "
					End If


					If Request.Form("txtRNOutcomeSmoking")=1 Then
					strSQL = strSQL & ", RNOutcomeSmoking= 1 "
					Else strSQL = strSQL & ", RNOutcomeSmoking= 0 "
					End If
					If Request.Form("txtRNOutcomeChewing")=1 Then
					strSQL = strSQL & ", RNOutcomeChewing= 1 "
					Else strSQL = strSQL & ", RNOutcomeChewing= 0 "
					End If
					If Request.Form("txtRNOutcomeDeclined")=1 Then
					strSQL = strSQL & ", RNOutcomeDeclined= 1 "
					Else strSQL = strSQL & ", RNOutcomeDeclined= 0 "
					End If
					If Request.Form("txtRNOutcomeBMI")=1 Then
					strSQL = strSQL & ", RNOutcomeBMI= 1 "
					Else strSQL = strSQL & ", RNOutcomeBMI= 0 "
					End If
					If Request.Form("txtRNOutcomeBMIL")=1 Then
					strSQL = strSQL & ", RNOutcomeBMIL= 1 "
					Else strSQL = strSQL & ", RNOutcomeBMIL= 0 "
					End If
					If Request.Form("txtRNOutcomeInsurance")=1 Then
					strSQL = strSQL & ", RNOutcomeInsurance= 1 "
					Else strSQL = strSQL & ", RNOutcomeInsurance= 0 "
					End If
					If Request.Form("txtRNOutcomeInsuranceUW")=1 Then
					strSQL = strSQL & ", RNOutcomeInsuranceUW= 1 "
					Else strSQL = strSQL & ", RNOutcomeInsuranceUW= 0 "
					End If
					If Request.Form("txtRNOutcomeCaregiver")=1 Then
					strSQL = strSQL & ", RNOutcomeCaregiver= 1 "
					Else strSQL = strSQL & ", RNOutcomeCaregiver= 0 "
					End If
					If Request.Form("txtRNOutcomeReach") = 1 Then
					  strSQL = strSQL & ", RNOutcomeReach = 1 "
					Else
					  strSQL = strSQL & ", RNOutcomeReach = 0 "
					End If
					strSQL = strSQL & ", RNOutcomeOther = '" &Cstr(newstr(Request.Form("txtRNOutcomeOther"))) & "' "
					If Request.Form("txtRNConsultSchReview") = "S" Then
					  strSQL = strSQL & ", RNConsultSchReview = 'S'"
					ElseIf Request.Form("txtRNConsultSchReview") = "R" Then
					  strSQL = strSQL & ", RNConsultSchReview = 'R'"
					Else
					  strSQL = strSQL & ", RNConsultSchReview = null "
					End If
					If Request.Form("txtRNConsultReviewWeight") = 1 Then
					  strSQL = strSQL & ", RNConsultReviewWeight = 1"
					Else
					  strSQL = strSQL & ", RNConsultReviewWeight = 0"
					End If
					If Request.Form("txtRNConsultReviewCare") = 1 Then
					  strSQL = strSQL & ", RNConsultReviewCare = 1"
					Else
					  strSQL = strSQL & ", RNConsultReviewCare = 0"
					End If
					If Request.Form("txtRNConsultReviewDx") = 1 Then
					  strSQL = strSQL & ", RNConsultReviewDx = 1"
					Else
					  strSQL = strSQL & ", RNConsultReviewDx = 0"
					End If
					If Request.Form("txtRNConsultReviewNicCan") = 1 Then
					  strSQL = strSQL & ", RNConsultReviewNicCan = 1"
					Else
					  strSQL = strSQL & ", RNConsultReviewNicCan = 0"
					End If
					strSQL = strSQL & ", RNConsultReviewOther = '" & newstr(Request.Form("txtRNConsultReviewOther")) & "'"
					If Len(Request.Form("txtVerifyInsByDate")) = 0 Then
						strSQL = strSQL & ",VerifyInsByDate = Null"
					Else
						strSQL = strSQL & ",VerifyInsByDate = '" & Request.Form("txtVerifyInsByDate") & "'"
					End If
					strSQL = strSQL & ",InsDx = '" & newstr(Request.Form("txtInsDx")) & "'"
					strSQL = strSQL & ",InsComments = '" & newstr(Request.Form("txtInsComments")) & "'"

					If Request.Form("rncPt") = 1 Then
					  strSQL = strSQL & ",rncPt = 1"
					Else
					  strSQL = strSQL & ",rncPt = 0"
					End If
					If Request.Form("rncSpouse") = 1 Then
					  strSQL = strSQL & ",rncSpouse = 1"
					Else
					  strSQL = strSQL & ",rncSpouse = 0"
					End If
					If Request.Form("rncParent") = 1 Then
					  strSQL = strSQL & ",rncParent = 1"
					Else
					  strSQL = strSQL & ",rncParent = 0"
					End If
					If Request.Form("rncSO") = 1 Then
					  strSQL = strSQL & ",rncSO = 1"
					Else
					  strSQL = strSQL & ",rncSO = 0"
					End If
					strSQL = strSQL & ",rncOther = '" & newstr(Request.Form("rncOther")) & "'"
					If Request.Form("rncMD") = 1 Then
					  strSQL = strSQL & ",rncMD = 1"
					Else
					  strSQL = strSQL & ",rncMD = 0"
					End If
					If Request.Form("rncSW") = 1 Then
					  strSQL = strSQL & ",rncSW = 1"
					Else
					  strSQL = strSQL & ",rncSW = 0"
					End If
					If Request.Form("rncPFA") = 1 Then
					  strSQL = strSQL & ",rncPFA = 1"
					Else
					  strSQL = strSQL & ",rncPFA = 0"
					End If
					If Request.Form("rncACI") = 1 Then
					  strSQL = strSQL & ",rncACI = 1"
					Else
					  strSQL = strSQL & ",rncACI = 0"
					End If
					If Len(Request.Form("RefDecisionID")) = 0 Then
						strSQL = strSQL & ",RefDecisionID = Null"
					Else
						strSQL = strSQL & ",RefDecisionID = " & Request.Form("RefDecisionID")
					End If
					If Len(Request.Form("RefDecisionDate")) = 0 Then
						strSQL = strSQL & ",RefDecisionDate = Null"
					Else
						strSQL = strSQL & ",RefDecisionDate = '" & Request.Form("RefDecisionDate") & "'"
					End If
					If Request.Form("rdsTxMD") = 1 Then
					  strSQL = strSQL & ",rdsTxMD = 1"
					Else
					  strSQL = strSQL & ",rdsTxMD = 0"
					End If
					strSQL = strSQL & ",rdsTxMDc = '" & newstr(Request.Form("rdsTxMDc")) & "'"
					If Request.Form("rdsSW") = 1 Then
					  strSQL = strSQL & ",rdsSW = 1"
					Else
					  strSQL = strSQL & ",rdsSW = 0"
					End If
					strSQL = strSQL & ",rdsSWc = '" & newstr(Request.Form("rdsSWc")) & "'"
					If Request.Form("rdsNut") = 1 Then
					  strSQL = strSQL & ",rdsNut = 1"
					Else
					  strSQL = strSQL & ",rdsNut = 0"
					End If
					strSQL = strSQL & ",rdsNutc = '" & newstr(Request.Form("rdsNutc")) & "'"
					If Request.Form("rdsPsy") = 1 Then
					  strSQL = strSQL & ",rdsPsy = 1"
					Else
					  strSQL = strSQL & ",rdsPsy = 0"
					End If
					strSQL = strSQL & ",rdsPsyc = '" & newstr(Request.Form("rdsPsyc")) & "'"
					If Request.Form("rdsCard") = 1 Then
					  strSQL = strSQL & ",rdsCard = 1"
					Else
					  strSQL = strSQL & ",rdsCard = 0"
					End If
					strSQL = strSQL & ",rdsCardc = '" & newstr(Request.Form("rdsCardc")) & "'"
					If Request.Form("rdsHep") = 1 Then
					  strSQL = strSQL & ",rdsHep = 1"
					Else
					  strSQL = strSQL & ",rdsHep = 0"
					End If
					strSQL = strSQL & ",rdsHepc = '" & newstr(Request.Form("rdsHepc")) & "'"
					If Request.Form("rdsNeph") = 1 Then
					  strSQL = strSQL & ",rdsNeph = 1"
					Else
					  strSQL = strSQL & ",rdsNeph = 0"
					End If
					strSQL = strSQL & ",rdsNephc = '" & newstr(Request.Form("rdsNephc")) & "'"
					strSQL = strSQL & ",rdsOther = '" & newstr(Request.Form("rdsOther")) & "'"
					If Request.Form("rdaWt") = 1 Then
					  strSQL = strSQL & ",rdaWt = 1"
					Else
					  strSQL = strSQL & ",rdaWt = 0"
					End If
					strSQL = strSQL & ",rdaWtc = '" & newstr(Request.Form("rdaWtc")) & "'"
					If Request.Form("rdaCare") = 1 Then
					  strSQL = strSQL & ",rdaCare = 1"
					Else
					  strSQL = strSQL & ",rdaCare = 0"
					End If
					strSQL = strSQL & ",rdaCarec = '" & newstr(Request.Form("rdaCarec")) & "'"
					If Request.Form("rdaCT") = 1 Then
					  strSQL = strSQL & ",rdaCT = 1"
					Else
					  strSQL = strSQL & ",rdaCT = 0"
					End If
					strSQL = strSQL & ",rdaCTc = '" & newstr(Request.Form("rdaCTc")) & "'"
					If Request.Form("rdaEcho") = 1 Then
					  strSQL = strSQL & ",rdaEcho = 1"
					Else
					  strSQL = strSQL & ",rdaEcho = 0"
					End If
					strSQL = strSQL & ",rdaEchoc = '" & newstr(Request.Form("rdaEchoc")) & "'"
					If Request.Form("rda6MWT") = 1 Then
					  strSQL = strSQL & ",rda6MWT = 1"
					Else
					  strSQL = strSQL & ",rda6MWT = 0"
					End If
					strSQL = strSQL & ",rda6MWTc = '" & newstr(Request.Form("rda6MWTc")) & "'"
					If Request.Form("rdaLab") = 1 Then
					  strSQL = strSQL & ",rdaLab = 1"
					Else
					  strSQL = strSQL & ",rdaLab = 0"
					End If
					strSQL = strSQL & ",rdaLabc = '" & newstr(Request.Form("rdaLabc")) & "'"
					If Request.Form("rdaNCS") = 1 Then
					  strSQL = strSQL & ",rdaNCS = 1"
					Else
					  strSQL = strSQL & ",rdaNCS = 0"
					End If
					strSQL = strSQL & ",rdaNCSc = '" & newstr(Request.Form("rdaNCSc")) & "'"
					strSQL = strSQL & ",rdaOtherp = '" & newstr(Request.Form("rdaOtherp")) & "'"
					If Request.Form("rdaTxMD") = 1 Then
					  strSQL = strSQL & ",rdaTxMD = 1"
					Else
					  strSQL = strSQL & ",rdaTxMD = 0"
					End If
					strSQL = strSQL & ",rdaTxMDc = '" & newstr(Request.Form("rdaTxMDc")) & "'"
					If Request.Form("rdaSW") = 1 Then
					  strSQL = strSQL & ",rdaSW = 1"
					Else
					  strSQL = strSQL & ",rdaSW = 0"
					End If
					strSQL = strSQL & ",rdaSWc = '" & newstr(Request.Form("rdaSWc")) & "'"
					If Request.Form("rdaNut") = 1 Then
					  strSQL = strSQL & ",rdaNut = 1"
					Else
					  strSQL = strSQL & ",rdaNut = 0"
					End If
					strSQL = strSQL & ",rdaNutc = '" & newstr(Request.Form("rdaNutc")) & "'"
					If Request.Form("rdaPsy") = 1 Then
					  strSQL = strSQL & ",rdaPsy = 1"
					Else
					  strSQL = strSQL & ",rdaPsy = 0"
					End If
					strSQL = strSQL & ",rdaPsyc = '" & newstr(Request.Form("rdaPsyc")) & "'"
					If Request.Form("rdaCard") = 1 Then
					  strSQL = strSQL & ",rdaCard = 1"
					Else
					  strSQL = strSQL & ",rdaCard = 0"
					End If
					strSQL = strSQL & ",rdaCardc = '" & newstr(Request.Form("rdaCardc")) & "'"
					If Request.Form("rdaHep") = 1 Then
					  strSQL = strSQL & ",rdaHep = 1"
					Else
					  strSQL = strSQL & ",rdaHep = 0"
					End If
					strSQL = strSQL & ",rdaHepc = '" & newstr(Request.Form("rdaHepc")) & "'"
					If Request.Form("rdaNeph") = 1 Then
					  strSQL = strSQL & ",rdaNeph = 1"
					Else
					  strSQL = strSQL & ",rdaNeph = 0"
					End If
					strSQL = strSQL & ",rdaNephc = '" & newstr(Request.Form("rdaNephc")) & "'"
					strSQL = strSQL & ",rdaOthero = '" & newstr(Request.Form("rdaOthero")) & "'"
					If Request.Form("rdcBMIH") = 1 Then
					  strSQL = strSQL & ",rdcBMIH = 1"
					Else
					  strSQL = strSQL & ",rdcBMIH = 0"
					End If
					strSQL = strSQL & ",rdcBMIHc = '" & newstr(Request.Form("rdcBMIHc")) & "'"
					If Request.Form("rdcBMIL") = 1 Then
					  strSQL = strSQL & ",rdcBMIL = 1"
					Else
					  strSQL = strSQL & ",rdcBMIL = 0"
					End If
					strSQL = strSQL & ",rdcBMILc = '" & newstr(Request.Form("rdcBMILc")) & "'"
					If Request.Form("rdcSmoke") = 1 Then
					  strSQL = strSQL & ",rdcSmoke = 1"
					Else
					  strSQL = strSQL & ",rdcSmoke = 0"
					End If
					strSQL = strSQL & ",rdcSmokec = '" & newstr(Request.Form("rdcSmokec")) & "'"
					If Request.Form("rdcChew") = 1 Then
					  strSQL = strSQL & ",rdcChew = 1"
					Else
					  strSQL = strSQL & ",rdcChew = 0"
					End If
					strSQL = strSQL & ",rdcChewc = '" & newstr(Request.Form("rdcChewc")) & "'"
					If Request.Form("rdcMar") = 1 Then
					  strSQL = strSQL & ",rdcMar = 1"
					Else
					  strSQL = strSQL & ",rdcMar = 0"
					End If
					strSQL = strSQL & ",rdcMarc = '" & newstr(Request.Form("rdcMarc")) & "'"
					If Request.Form("rdcLOC") = 1 Then
					  strSQL = strSQL & ",rdcLOC = 1"
					Else
					  strSQL = strSQL & ",rdcLOC = 0"
					End If
					strSQL = strSQL & ",rdcLOCc = '" & newstr(Request.Form("rdcLOCc")) & "'"
					If Request.Form("rdcII") = 1 Then
					  strSQL = strSQL & ",rdcII = 1"
					Else
					  strSQL = strSQL & ",rdcII = 0"
					End If
					strSQL = strSQL & ",rdcIIc = '" & newstr(Request.Form("rdcIIc")) & "'"
					If Request.Form("rdcMC") = 1 Then
					  strSQL = strSQL & ",rdcMC = 1"
					Else
					  strSQL = strSQL & ",rdcMC = 0"
					End If
					strSQL = strSQL & ",rdcMCc = '" & newstr(Request.Form("rdcMCc")) & "'"
					If Request.Form("rdcPNI") = 1 Then
					  strSQL = strSQL & ",rdcPNI = 1"
					Else
					  strSQL = strSQL & ",rdcPNI = 0"
					End If
					strSQL = strSQL & ",rdcPNIc = '" & newstr(Request.Form("rdcPNIc")) & "'"
					If Request.Form("rdcURP") = 1 Then
					  strSQL = strSQL & ",rdcURP = 1"
					Else
					  strSQL = strSQL & ",rdcURP = 0"
					End If
					strSQL = strSQL & ",rdcURPc = '" & newstr(Request.Form("rdcURPc")) & "'"
					strSQL = strSQL & ",rdcOther = '" & newstr(Request.Form("rdcOther")) & "'"

					strSQL = strSQL & " WHERE ReferralID = " & Request.QueryString("Referral")
					oConn.Execute(strSQL)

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


					'Set required variables
					adCmdText = 1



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
					<table border=0 cellpadding="1" cellspacing="0" style="font:10pt Arial" width=800>
						<tr>
							<td width="33%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td width="33%" align=center><p>Referred: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
							<td align=right><input onclick = "window.print();" value="Print" type="button"/></td>
						</tr>
					</table>
					<form action="wuPerReferralTest.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post>
					<input type="hidden" name="Action" value="Update">
					<table border="0" cellpadding="1" cellspacing="0" style="font:10pt Arial">
						<tr>
							<td>Attending: <select name=cboUPIN>
							<option></option>
							<%
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from LungAttendings ORDER BY Name", Oconn, 1, 3
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
							Loop
							objRS3.Close
							Set objRS3 = Nothing
							%>
							</select></td>
						</tr>
						<tr>
							<td>Diagnosis: <select name=Dx onchange="DropDownChanged(this.value,'CF')">
							<option></option>
							<option <%If objRS("Dx")="CF" Then Response.Write "Selected"%>>CF</option>
							</select></td>
						</tr>
						<tr>
						<td>Referral Reason: <input type=text name=txtReason size=40 maxlength=250 value="<%=objRS("ReferralReason")%>"></td>
						</tr>
					</table>
					<table border="1" cellpadding="2" cellspacing="0" style="font:9pt Arial">
						<tr bgcolor=lightyellow>
							<td></td>
							<td align=center>Task</td>
							<td align=center>Done</td>
							<td align=center>Staff</td>
							<td align=center>Comments</td>
						</tr>
						<tr>
							<td  align="center">1.</td>
							<td>Referral received via <Select name="txtVia" >
											<Option <% If objRS("Via")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Via")="Fax" Then Response.Write "Selected"%>>Fax
											<Option <% If objRS("Via")="LVRS" Then Response.Write "Selected"%>>LVRS
											<Option <% If objRS("Via")="Mail" Then Response.Write "Selected"%>>Mail
											<Option <% If objRS("Via")="Patient Call" Then Response.Write "Selected"%>>Patient Call
											<Option <% If objRS("Via")="Physician Call" Then Response.Write "Selected"%>>Physician Call
											<Option <% If objRS("Via")="UW Clinic" Then Response.Write "Selected"%>>UW Clinic
											</Select></td>
							<td align="center"><%=objRS("ReferralDate")%></td>
							<td align="center">
							<%Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							objRSAll.Open "Select * from LungEmployees where  Job in ('Nurse','PCC') And Workup = 1 And Inactive = 0 Order by EmployLName, EmployFName", Oconn, 1, 3
							%>
							<select name=cboEmployeeID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("EmployeeID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td><textarea rows=2 cols=45 name=txtComments style="font:9pt Arial"><%=objRS("Comments")%></textarea></td>
						</tr>
						<tr>
							<td  align="center" >2.</td>
							<td>Fax acknowledgment to referring MD</td>
							<td align="center"><input type=text name=txtMDsLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDsLetterDate")%>" ID="Text1"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMDsLetterID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MDsLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td>
							<%If objRS("Dx") = "CF" Then
								Response.Write "<div id='CF' style='display:block'>"
							Else
								Response.Write "<div id='CF' style='display:none'>"
							End If%>
							CF LTx referral form received?
							<br><input type=radio name=CFLTxRefRcvd value=Yes <%If objRS("CFLTxRefRcvd")="Yes" Then Response.Write "CHECKED"%>> Yes - Fax <a target=_blank href=ProvSatisfactionSurvey.pdf><u>Satisfaction Survey</u><a> to provider
							<br><input type=radio name=CFLTxRefRcvd value=No <%If objRS("CFLTxRefRcvd")="No" Then Response.Write "CHECKED"%>> No - Fax <a target=_blank href=ProvReferralForm.pdf><u>Referral Form</u><a> & <a target=_blank href=ProvSatisfactionSurvey.pdf><u>Satisfaction Survey</u><a> to provider<br>
							</div>
							Info Needed:&nbsp;&nbsp;<input type=checkbox name=txtAcknowNeedDemo value=1 <% If objRS("AcknowNeedDemo") Then Response.Write "CHECKED"%>>Patient Demo
							&nbsp;&nbsp;<input type=checkbox name=txtAcknowNeedNPI value=1 <% If objRS("AcknowNeedNPI") Then Response.Write "CHECKED"%>>Physician NPI
							<br><input type=checkbox name=txtAcknowNeedDx value=1 <% If objRS("AcknowNeedDx") Then Response.Write "CHECKED"%>>Patient Diagnosis
							&nbsp;&nbsp;<input type=checkbox name=txtAcknowNeedNotes value=1 <% If objRS("AcknowNeedNotes") Then Response.Write "CHECKED"%>>Chart Notes
							&nbsp;&nbsp;<input type=checkbox name=txtAcknowNeedPFTs value=1 <% If objRS("AcknowNeedPFTs") Then Response.Write "CHECKED"%>>Serial PFTs
							<br><input type=checkbox name=txtAcknowNeedChestCT value=1 <% If objRS("AcknowNeedChestCT") Then Response.Write "CHECKED"%>>Chest CT Report
							&nbsp;&nbsp;<input type=checkbox name=txtAcknowNeedLVRS value=1 <% If objRS("AcknowNeedLVRS") Then Response.Write "CHECKED"%>>LVRS
							&nbsp;&nbsp;<input type=checkbox name=txtAcknowNeedCardiacStudies value=1 <% If objRS("AcknowNeedCardiacStudies") Then Response.Write "CHECKED"%>>Echo
							<br><input type=checkbox name=txtAcknowNeedRCath value=1 <% If objRS("AcknowNeedRCath") Then Response.Write "CHECKED"%>>R Heart Cath
							&nbsp;&nbsp;<input type=checkbox name=txtAcknowNeedLCath value=1 <% If objRS("AcknowNeedLCath") Then Response.Write "CHECKED"%>>L Heart Cath
							&nbsp;&nbsp;<a href="../reports/letterAcknowledgment.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">View Fax</a>
							</td>
						</tr>
						<tr>
							<td  align="center" >3.</td>
							<td >Records to RN for review</td>
							<td align="center"><input type=text name=txtRecordsRNDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RecordsRNDate")%>" ID="Text3"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboRecordsRNID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("RecordsRNID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ><input type=text name=txtRecordsRNNote size=45 maxlength=250 value="<%=objRS("RecordsRNNote")%>" ID="Text4"></td>
						</tr>
						<tr>
							<td  align="center" >4.</td>
							<td  >RN phone consult </td>
							<td  align="center"><input type=text name=txtRNConsultDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RNConsultDate")%>" ID="Text2"></td>
							<td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from LungEmployees where EmployeeLogin in ('amybaker','khoffman','hpresto2','nweat') And Inactive = 0 Order by EmployLName, EmployFName", Oconn, 1, 3%>
							<select name=cboRNConsultID ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("RNConsultID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing%>
							</select></td>
							<td>Call Participants:
							&nbsp;&nbsp;<input type=checkbox name=rncPt value=1 <% If objRS("rncPt") Then Response.Write "CHECKED"%>>Patient
							&nbsp;&nbsp;<input type=checkbox name=rncSpouse value=1 <% If objRS("rncSpouse") Then Response.Write "CHECKED"%>>Spouse
							&nbsp;&nbsp;<input type=checkbox name=rncParent value=1 <% If objRS("rncParent") Then Response.Write "CHECKED"%>>Parent
							&nbsp;&nbsp;<input type=checkbox name=rncSO value=1 <% If objRS("rncSO") Then Response.Write "CHECKED"%>>SO
							&nbsp;&nbsp;Other: <input type=text name=rncOther size=20 maxlength=50 value="<%=objRS("rncOther")%>">
							<br>Screening Decision:
							&nbsp;&nbsp;<input type=checkbox name=rncMD value=1 <% If objRS("rncMD") Then Response.Write "CHECKED"%>>Consult/Review with MD
							&nbsp;&nbsp;<input type=checkbox name=rncSW value=1 <% If objRS("rncSW") Then Response.Write "CHECKED"%>>Consult/Review with SW
							<br>&nbsp;&nbsp;<input type=checkbox name=rncPFA value=1 <% If objRS("rncPFA") Then Response.Write "CHECKED"%>>Proceed with FC and Appt Plan
							&nbsp;&nbsp;<input type=checkbox name=rncACI value=1 <% If objRS("rncACI") Then Response.Write "CHECKED"%>>Absolute Contraindication Identified
							</td>
						</tr>
						<tr>
							<td  align="center" >5.</td>
							<td>Referral Decision</td>
							<td align="center"><input type=text name=RefDecisionDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RefDecisionDate")%>" ID="Text5"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=RefDecisionID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("RefDecisionID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td>
							<u>Schedule Appts</u>
							<br>&nbsp;&nbsp;Schedule patient after financial clearance for:
							<br>&nbsp;&nbsp;<input type=checkbox name=rdsTxMD value=1 <% If objRS("rdsTxMD") Then Response.Write "CHECKED"%>>Lung Tx MD
							<input type=text name=rdsTxMDc size=50 maxlength=50 value="<%=objRS("rdsTxMDc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdsSW value=1 <% If objRS("rdsSW") Then Response.Write "CHECKED"%>>SW
							<input type=text name=rdsSWc size=50 maxlength=50 value="<%=objRS("rdsSWc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdsNut value=1 <% If objRS("rdsNut") Then Response.Write "CHECKED"%>>Nutrition
							<input type=text name=rdsNutc size=50 maxlength=50 value="<%=objRS("rdsNutc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdsPsy value=1 <% If objRS("rdsPsy") Then Response.Write "CHECKED"%>>Psych
							<input type=text name=rdsPsyc size=50 maxlength=50 value="<%=objRS("rdsPsyc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdsCard value=1 <% If objRS("rdsCard") Then Response.Write "CHECKED"%>>Cardiology
							<input type=text name=rdsCardc size=50 maxlength=50 value="<%=objRS("rdsCardc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdsHep value=1 <% If objRS("rdsHep") Then Response.Write "CHECKED"%>>Hepatology
							<input type=text name=rdsHepc size=50 maxlength=50 value="<%=objRS("rdsHepc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdsNeph value=1 <% If objRS("rdsNeph") Then Response.Write "CHECKED"%>>Nephrology
							<input type=text name=rdsNephc size=50 maxlength=50 value="<%=objRS("rdsNephc")%>">
							<br>&nbsp;&nbsp;Other: <input type=text name=rdsOther size=50 maxlength=50 value="<%=objRS("rdsOther")%>">
							<br><br><u>Additional Testing/Steps Needed</u>
							<br>&nbsp;&nbsp;Patient requires RN review prior to scheduling for:
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaWt value=1 <% If objRS("rdaWt") Then Response.Write "CHECKED"%>>Weight
							<input type=text name=rdaWtc size=50 maxlength=50 value="<%=objRS("rdaWtc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaCare value=1 <% If objRS("rdaCare") Then Response.Write "CHECKED"%>>Caregivers
							<input type=text name=rdaCarec size=50 maxlength=50 value="<%=objRS("rdaCarec")%>">
							<br>&nbsp;&nbsp;Diagnostic Testing
							<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox name=rdaCT value=1 <% If objRS("rdaCT") Then Response.Write "CHECKED"%>>CT Chest
							<input type=text name=rdaCTc size=50 maxlength=50 value="<%=objRS("rdaCTc")%>">
							<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox name=rdaEcho value=1 <% If objRS("rdaEcho") Then Response.Write "CHECKED"%>>Echo
							<input type=text name=rdaEchoc size=50 maxlength=50 value="<%=objRS("rdaEchoc")%>">
							<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox name=rda6MWT value=1 <% If objRS("rda6MWT") Then Response.Write "CHECKED"%>>6 MWT
							<input type=text name=rda6MWTc size=50 maxlength=50 value="<%=objRS("rda6MWTc")%>">
							<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox name=rdaLab value=1 <% If objRS("rdaLab") Then Response.Write "CHECKED"%>>Labs
							<input type=text name=rdaLabc size=50 maxlength=50 value="<%=objRS("rdaLabc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaNCS value=1 <% If objRS("rdaNCS") Then Response.Write "CHECKED"%>>Nicotine or Cannabinoid Screening
							<input type=text name=rdaNCSc size=50 maxlength=50 value="<%=objRS("rdaNCSc")%>">
							<br>&nbsp;&nbsp;Other: <input type=text name=rdaOtherp size=50 maxlength=50 value="<%=objRS("rdaOtherp")%>">
							<br>&nbsp;&nbsp;Once reviewed, proceed with scheduling for:
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaTxMD value=1 <% If objRS("rdaTxMD") Then Response.Write "CHECKED"%>>Lung Tx MD
							<input type=text name=rdaTxMDc size=50 maxlength=50 value="<%=objRS("rdaTxMDc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaSW value=1 <% If objRS("rdaSW") Then Response.Write "CHECKED"%>>SW
							<input type=text name=rdaSWc size=50 maxlength=50 value="<%=objRS("rdaSWc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaNut value=1 <% If objRS("rdaNut") Then Response.Write "CHECKED"%>>Nutrition
							<input type=text name=rdaNutc size=50 maxlength=50 value="<%=objRS("rdaNutc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaPsy value=1 <% If objRS("rdaPsy") Then Response.Write "CHECKED"%>>Psych
							<input type=text name=rdaPsyc size=50 maxlength=50 value="<%=objRS("rdaPsyc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaCard value=1 <% If objRS("rdaCard") Then Response.Write "CHECKED"%>>Cardiology
							<input type=text name=rdaCardc size=50 maxlength=50 value="<%=objRS("rdaCardc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaHep value=1 <% If objRS("rdaHep") Then Response.Write "CHECKED"%>>Hepatology
							<input type=text name=rdaHepc size=50 maxlength=50 value="<%=objRS("rdaHepc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdaNeph value=1 <% If objRS("rdaNeph") Then Response.Write "CHECKED"%>>Nephrology
							<input type=text name=rdaNephc size=50 maxlength=50 value="<%=objRS("rdaNephc")%>">
							<br>&nbsp;&nbsp;Other: <input type=text name=rdaOthero size=50 maxlength=50 value="<%=objRS("rdaOthero")%>">
							<br><br><u>Close Referral</u>
							<br>&nbsp;&nbsp;Reasons:
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcBMIH value=1 <% If objRS("rdcBMIH") Then Response.Write "CHECKED"%>>BMI high
							<input type=text name=rdcBMIHc size=50 maxlength=50 value="<%=objRS("rdcBMIHc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcBMIL value=1 <% If objRS("rdcBMIL") Then Response.Write "CHECKED"%>>BMI low
							<input type=text name=rdcBMILc size=50 maxlength=50 value="<%=objRS("rdcBMILc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcSmoke value=1 <% If objRS("rdcSmoke") Then Response.Write "CHECKED"%>>Smoking
							<input type=text name=rdcSmokec size=50 maxlength=50 value="<%=objRS("rdcSmokec")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcChew value=1 <% If objRS("rdcChew") Then Response.Write "CHECKED"%>>Chewing
							<input type=text name=rdcChewc size=50 maxlength=50 value="<%=objRS("rdcChewc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcMar value=1 <% If objRS("rdcMar") Then Response.Write "CHECKED"%>>Marijuana
							<input type=text name=rdcMarc size=50 maxlength=50 value="<%=objRS("rdcMarc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcLOC value=1 <% If objRS("rdcLOC") Then Response.Write "CHECKED"%>>Lack of Caregivers
							<input type=text name=rdcLOCc size=50 maxlength=50 value="<%=objRS("rdcLOCc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcII value=1 <% If objRS("rdcII") Then Response.Write "CHECKED"%>>Insufficient or lack of insurance
							<input type=text name=rdcIIc size=50 maxlength=50 value="<%=objRS("rdcIIc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcMC value=1 <% If objRS("rdcMC") Then Response.Write "CHECKED"%>>Medical Contraindication
							<input type=text name=rdcMCc size=50 maxlength=50 value="<%=objRS("rdcMCc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcPNI value=1 <% If objRS("rdcPNI") Then Response.Write "CHECKED"%>>Patient not interested
							<input type=text name=rdcPNIc size=50 maxlength=50 value="<%=objRS("rdcPNIc")%>">
							<br>&nbsp;&nbsp;<input type=checkbox name=rdcURP value=1 <% If objRS("rdcURP") Then Response.Write "CHECKED"%>>Unable to reach Patient
							<input type=text name=rdcURPc size=50 maxlength=50 value="<%=objRS("rdcURPc")%>">
							<br>&nbsp;&nbsp;Other: <input type=text name=rdcOther size=50 maxlength=50 value="<%=objRS("rdcOther")%>">
							<br><br><a href="../reports/emailRefDecision.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target=email>Notify PC</a>
							</td>
					</tr>
						<tr>
							<td  align="center" >6.</td>
							<td>Fax RN phone consult outcome to referring MD</td>
							<td align="center"><input type=text name=txtFaxRNPlanDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("FaxRNPlanDate")%>" ID="Text5"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboFaxRNPlanID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("FaxRNPlanID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td>
							Negative Outcomes:&nbsp;&nbsp;<input type=checkbox name=txtRNOutcomeReach value=1 <% If objRS("RNOutcomeReach") Then Response.Write "CHECKED"%>>Unable to Reach
							&nbsp;&nbsp;<input type=checkbox name=txtRNOutcomeSmoking value=1 <% If objRS("RNOutcomeSmoking") Then Response.Write "CHECKED"%>>Smoking
							<br><input type=checkbox name=txtRNOutcomeChewing value=1 <% If objRS("RNOutcomeChewing") Then Response.Write "CHECKED"%>>Chewing Tobacco
							&nbsp;&nbsp;<input type=checkbox name=txtRNOutcomeDeclined value=1 <% If objRS("RNOutcomeDeclined") Then Response.Write "CHECKED"%>>Declined
							&nbsp;&nbsp;<input type=checkbox name=txtRNOutcomeBMI value=1 <% If objRS("RNOutcomeBMI") Then Response.Write "CHECKED"%>>BMI High
							<br><input type=checkbox name=txtRNOutcomeBMIL value=1 <% If objRS("RNOutcomeBMIL") Then Response.Write "CHECKED"%>>BMI Low
							&nbsp;&nbsp;<input type=checkbox name=txtRNOutcomeInsurance value=1 <% If objRS("RNOutcomeInsurance") Then Response.Write "CHECKED"%>>Insufficient Insurance
							<br><input type=checkbox name=txtRNOutcomeInsuranceUW value=1 <% If objRS("RNOutcomeInsuranceUW") Then Response.Write "CHECKED"%>>No UWMC Insurance
							&nbsp;&nbsp;<input type=checkbox name=txtRNOutcomeCaregiver value=1 <% If objRS("RNOutcomeCaregiver") Then Response.Write "CHECKED"%>>No Caregiver
							&nbsp;&nbsp;<a href="../reports/letterRNPhoneOutcome.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">View Fax</a>
							</td>
					</tr>
						<tr>
							<td  align="center" >7.</td>
							<td>Submit insurance clearance</td>
							<td align="center"><input type=text name=txtAuthDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AuthDate")%>" ID="Text7"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAuthID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("AuthID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td>Insurance to be Verified By Date: <input value="<%=objRS("VerifyInsByDate")%>" type=text onBlur="validate_date(this,'Finance Date')" maxlength=10 name=txtVerifyInsByDate size=10>
							<br>Dx Code(s): <input value="<%=objRS("InsDx")%>" type=text name=txtInsDx size=35>
							<br>Comments: <input value="<%=objRS("InsComments")%>" type=text name=txtInsComments size=35></td>
						</tr>
						<tr>
							<td align="center">8.</td>
							<td>Insurance authorization obtained</td>
							<td align="center"><input type=text name=txtAuthObtained size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AuthObtained")%>" ID="Text7"></td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						</tr>
						<tr>
							<td align="center">9.</td>
							<td>Tx Clinic appt date/time <input type=text name=txtClinicAppointDate size=8 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicAppointDate")%>">
							at <input type=text name=txtClinicAppointStart size=5 value="<%=objRS("ClinicAppointStart")%>"><br>and letter packet sent</td>
							<td  align="center"><input type=text name=txtClinicDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicDate")%>"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboClinicID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ClinicID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td >
							<textarea rows=5 cols=45 name="txtClinicNote" style="font:9pt Arial"><%=objRS("ClinicNote")%></textarea>
							</td>
						</tr>
						<tr>
							<td align="center" >10.</td>
							<td>Sent Letter to Referring MD</td>
							<td align="center"><input type=text name=txtMDLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDLetterDate")%>" ID="Text6"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMDLetterID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MDLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ><a href="../reports/letterAppointToMD.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">View Letter</a>
							</td>
						</tr>
						<tr>
							<td align="center" >11.</td>
							<td>Sent Vaccine Hx Letter to Patient</td>
							<td align="center"><input type=text name=txtPatVHLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PatVHLetterDate")%>" ID="Text6"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPatVHLetterID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PatVHLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>

							<td ><a href="../reports/letterPatVH.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">View Letter</a>
							</td>
						</tr>
						<tr>
							<td  align="center" >12.</td>
							<td  >Sent Psych Eval Form to Patient</td>
							<td align="center"><input type=text name=txtPatPEFormDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PatPEFormDate")%>" ID="Text6"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPatPEFormID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PatPEFormID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td >
							<a href="../patient/otpsiPreForm.asp?ID=<%=Request.QueryString("ID")%>" target="report">View Form</a>
							</td>
						</tr>
						<tr>
							<td  align="center" >13.</td>
							<td>Clinic appts entered into Calendar</td>
							<td align="center"><input type=text name=txtRegDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RegDate")%>"></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboRegID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("RegID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							'Close and dereference database objects
							objRSAll.Close
							Set objRSAll = Nothing
							%>
							</select></td>
							<td ><input type=text name=txtRegNote size=45 maxlength=250 value="<%=objRS("RegNote")%>" ></td>
						</tr>
				</table>
				<table border=0 cellpadding="0" cellspacing="0" style="font:9pt Arial" width=800>
					<tr><td>
					<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Save">
						<input type=reset value="Reset">
						<%If Request("btnSubmit") = "Save" Then Response.Write "<font color=purple><b>Save Successful!</b></font>"
					End If%>
					</td></tr>
				</table>
				<%
				objRS.Close
				Set objRS = Nothing
		End If
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		oConn.Close
		Set oConn = Nothing
		%>
		</form>
	</body>
</html>