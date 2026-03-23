<%
Option Explicit
If Request("ex") = 1 Then
  Response.ContentType = "application/vnd.ms-excel"
Else
  %>
  <html>
  <head>
  <title>MAX Report</title>
  <link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
  </head>
  <body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
  <%
End If
Dim oConn
Dim adCmdStoredProc
Dim adInteger
Dim adParamInput
Dim adCmdText
Dim objCmd2
Dim objRS4
Dim objRS5
Dim objRS6
Dim objRS7
Dim objRS8
Dim objRS9
Dim objRS10
Dim adFldIsNullable
Dim objRS3
Dim objCmd
Dim ofield
Dim objParm2
Dim ObjRS2
Dim objRS1
Dim strOpen
Dim objParm
Dim ObjRS
Dim Counter
Dim PersonCounter
Dim NewRefTotal
Dim NotEligTotal
Dim OnHoldTotal
Dim DonatedTotal
Dim ProceedingTotal
Dim Sum
Dim icount
Dim MeanDaysReferral
Dim MeanDaysScreening
Dim MeanDaysRoiReceived
Dim MeanDaysRecReceived
Dim MeanDaysIntake
Dim MeanDaysWorkup
Dim MeanDaysEvaluation
Dim MeanDaysSelection
Dim MeanDaysPreOp
Dim MeanDaysDonated
Dim DonorType,sortBy,sqlCnt

Set oConn = Server.CreateObject("ADODB.connection")
oConn.open Session("conn_max")

adCmdStoredProc = 4
adInteger = 3
adParamInput = 1
adFldIsNullable = 30

sortBy = Request("sortBy")
If Len(sortBy) = 0 Then sortBy = "dw.ReferralDate"
%>
<br><center><font size=+2>UWMC Living Kidney Donor Program</font></center>
<center><font size=+1>Referrals Outcome for all new referrals between <%=Request("txtStart")%> and <%=Request("txtEnd")%> as of <%=Date%> </font><br/>
<%If Request("ex") <> 1 Then%>
	<form target="report" action="listDaysInPhase.asp?txtStart=<%=Request("txtStart")%>&txtEnd=<%=Request("txtEnd")%>" method=post>
	Sorted by <select name=sortBy>
	<option <%If sortBy = "dw.ReferralDate" Then Response.Write "selected"%> value="dw.ReferralDate">Referral Date
	<option <%If sortBy = "dd.PatientStatus" Then Response.Write "selected"%> value="dd.PatientStatus">Status
	<option <%If sortBy = "PatientName" Then Response.Write "selected"%> value="PatientName">Donor Name
	</select>
  	<input type=submit value=View><br><a href=listDaysInPhase.asp?ex=1&txtStart=<%=Request("txtStart")%>&txtEnd=<%=Request("txtEnd")%>&sortBy=<%=Request("sortBy")%>><font color=blue>Export to Excel</font></a>
	</form>
<%End If
Response.Write "</center>"

sqlCnt = "select * from ListReferrals where PatientType = 'Donor' and [Donor Type] not like '%Outside eval%' and Organ = 'Kidney' and ReferralDate between '" & Request("txtStart") & "' and '" & Request("txtEnd") & "'"
Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open sqlCnt,oConn,1,3
NewRefTotal = objRS1.RecordCount
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open sqlCnt & " and PatientStatus in ('Denied','Not a Donor')",oConn,1,3
NotEligTotal = objRS1.RecordCount
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open sqlCnt & " and PatientStatus like '%On-hold%'",oConn,1,3
OnHoldTotal = objRS1.RecordCount
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open sqlCnt & " and PatientStatus like '%donat%'",oConn,1,3
DonatedTotal = objRS1.RecordCount
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open sqlCnt & " and PatientStatus = 'Proceeding'",oConn,1,3
ProceedingTotal = objRS1.RecordCount
objRS1.Close
Set objRS1 = Nothing
%>
<table border=1 cellpadding="0" cellspacing="0" width="50%">
	<tr>
	    <td>Total New Referral</td>
	    <td># Not Eligible</td>
	    <td># On Hold</td>
	    <td># Donated</td>
	    <td># Proceeding</td>
	</tr>
	<tr>
	    <td><%=NewRefTotal%></td>
	    <td><%=NotEligTotal%></td>
	    <td><%=OnHoldTotal%></td>
	    <td><%=DonatedTotal%></td>
	    <td><%=ProceedingTotal%></td>
	</tr>
</table>
<br>
<table align=center>
	<tr><td bgcolor=#90EE90>&nbsp;&nbsp;&nbsp;&nbsp;</td><td>Days > 60&nbsp;&nbsp;&nbsp;&nbsp;</td>
	<td bgcolor=#FF0000>&nbsp;&nbsp;&nbsp;&nbsp;</td><td>Days < 0</td></tr>
</table>
<br>
<%
strOpen = "SELECT DISTINCT PatientName=dd.LastName+', '+dd.FirstName" & _
",dd.PatientID" & _
",HospitalNum='U'+Replace(dd.HospitalNum,'-','')" & _
",dd.PatientStatus" & _
",dw.ReferralID" & _
",dw.ReferralDate" & _
",dw.DonorAgree" & _
",Nurse=LEFT(de.EmployFName,1)+de.EmployMInitial+LEFT(de.EmployLName,1)" & _
",Recipient=rd.LastName+', '+rd.FirstName" & _
",RecipientID=rd.PatientID" & _
",RecipientMRN='U'+Replace(rd.HospitalNum,'-','')" & _
" FROM PatientDemographic dd" & _
",Workup dw" & _
" LEFT JOIN Employees de ON dw.NurseCoordID = de.EmployeeID" & _
" LEFT JOIN LivingDonors dl ON dw.PatientID = dl.DonorPatientID" & _
" LEFT JOIN PatientDemographic rd ON dl.PatientID = rd.PatientID" & _
" WHERE dd.PatientType = 'Donor'" & _
" AND dd.PatientID = dw.PatientID" & _
" AND dw.Organ != 'Liver'" & _
" AND dw.DonorAgree not like '%Outside eval%'" & _
" AND dw.ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'" & _
" ORDER BY " & sortBy
Set objRS1 = oConn.Execute(strOpen)
PersonCounter=0
%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<th>Status</th>
<th>Type (Direct)</th>
<th>Type (SCH)</th>
<th>Type (NKR)</th>
<th>Type (Lab)</th>
<th>Donor</th>
<th>Donor MRN</th>
<th>Recipient</th>
<th>Recipient MRN</th>
<th>Referral Date</th>
<th>Days In New Referral</th>
<th>Days In Screening Completed</th>
<th>Days In ROI Received</th>
<th>Days In Records Received</th>
<th>Days In Records Reviewed</th>
<th>Days In Workup</th>
<th>Days In Evaluation</th>
<th>Days In Selection</th>
<th>Days In Pre-Op</th>
<th>Days In Donated</th>
<%
Set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Fields.Append "PatientID", adInteger, 20
      		    objRS.Fields.Append "DaysReferral", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysScreening", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysRoiReceived", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysRecReceived", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysIntake", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysWorkup", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysEvaluation", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysSelection", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysPreOp", adInteger, adFldIsNullable
      		    objRS.Fields.Append "DaysDonated", adInteger, adFldIsNullable
objRS.Open

Do while not objRS1.EOF

Set objRS2 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.qLKDFLow where ReferralID = '"&objRS1("ReferralID")&"' "
objRS2.Open strOpen , Oconn, 1, 3

objRS.AddNew
objRS("PatientID")= objRS1("PatientID")

PersonCounter = PersonCounter+1
Response.write "<tr><td>"&PersonCounter&"</td>"
Response.write "<td>"&objRS1("PatientStatus")& "</td>"

DonorType = objRS1("DonorAgree")
Response.write "<td>"
If InStr(DonorType,"Directed") > 0 Then
  Response.write "Directed"
ElseIf InStr(DonorType,"Non-directed") > 0 Then
  Response.write "Non-directed"
End If
Response.write "</td><td>"
If InStr(DonorType,"SCH") > 0 Then
  Response.write "SCH"
End If
Response.write "</td><td>"
If InStr(DonorType,"NKR") > 0 Then
  Response.write "NKR"
End If
Response.write "</td><td>"
If InStr(DonorType,"Local") > 0 Then
  Response.write "Local"
ElseIf InStr(DonorType,"Outside") > 0 Then
  Response.write "Outside"
End If
Response.write "</td>"
%>
<td><a target=_blank href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&Donor=1&ID=<%=objRS1("PatientID")%>&MRN=<%=objRS1("HospitalNum")%>><%=objRS1("PatientName")%></a></td>
<td><%=objRS1("HospitalNum")%></td>
<td><a target=_blank href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&Donor=&ID=<%=objRS1("RecipientID")%>&MRN=<%=objRS1("RecipientMRN")%>><%=objRS1("Recipient")%></a></td>
<td><%=objRS1("RecipientMRN")%></td>
<td><%=objRS1("ReferralDate")%></td>
<%
Response.write "<td"
                                                 if Len(objRS2("LOTNewReferral"))>0 then
                                                     objRS("DaysReferral") = objRS2("LOTNewReferral")
                                                     response.write chgBg(objRS2("LOTNewReferral"))
                                                 elseif len(objRS2("RoiReceivedDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralRoiReceived")
							                         response.write chgBg(objRS2("LOTNewReferralRoiReceived"))
                                                 elseif len(objRS2("RecReceivedDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralRecReceived")
							                         response.write chgBg(objRS2("LOTNewReferralRecReceived"))
                                                 elseif len(objRS2("MDReviewDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralIntake")
							                         response.write chgBg(objRS2("LOTNewReferralIntake"))
							                     elseif len(objRS2("StartWorkupDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralWorkup")
							                         response.write chgBg(objRS2("LOTNewReferralWorkup"))
							                     elseif len(objRS2("DonorAppointDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralMedEval")
							                         response.write chgBg(objRS2("LOTNewReferralMedEval"))
							                     elseif len(objRS2("CommitteeDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralSelection")
							                         response.write chgBg(objRS2("LOTNewReferralSelection"))
							                     elseif len(objRS2("PreOpDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralPreOp")
							                         response.write chgBg(objRS2("LOTNewReferralPreOp"))
							                     elseif len(objRS2("OpDate"))>0 then
							                         objRS("DaysReferral") = objRS2("LOTNewReferralDonated")
							                         response.write chgBg(objRS2("LOTNewReferralDonated"))
							                     else
							                         objRS("DaysReferral") = objRS2("LOTCurrentNewReferral")
							                         response.write chgBg(objRS2("LOTCurrentNewReferral"))
							                     End If
Response.write "</td>"
Response.write "<td"
                                                 if len(objRS2("LOTIDAScreen"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreen")
							                         response.write chgBg(objRS2("LOTIDAScreen"))
                                                 elseif len(objRS2("RecReceivedDate"))>0 and Len(objRS2("LOTIDAScreenRecReceived"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreenRecReceived")
							                         response.write chgBg(objRS2("LOTIDAScreenRecReceived"))
                                                 elseif len(objRS2("MDReviewDate"))>0 and Len(objRS2("LOTIDAScreenIntake"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreenIntake")
							                         response.write chgBg(objRS2("LOTIDAScreenIntake"))
							                     elseif len(objRS2("StartWorkupDate"))>0 and Len(objRS2("LOTIDAScreenWorkup"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreenWorkup")
							                         response.write chgBg(objRS2("LOTIDAScreenWorkup"))
							                     elseif len(objRS2("DonorAppointDate"))>0 and Len(objRS2("LOTIDAScreenMedEval"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreenMedEval")
							                         response.write chgBg(objRS2("LOTIDAScreenMedEval"))
							                     elseif len(objRS2("CommitteeDate"))>0 and Len(objRS2("LOTIDAScreenSelection"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreenSelection")
							                         response.write chgBg(objRS2("LOTIDAScreenSelection"))
							                     elseif len(objRS2("PreOpDate"))>0 and Len(objRS2("LOTIDAScreenPreOp"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreenPreOp")
							                         response.write chgBg(objRS2("LOTIDAScreenPreOp"))
							                     elseif len(objRS2("OpDate"))>0 and Len(objRS2("LOTIDAScreenDonated"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTIDAScreenDonated")
							                         response.write chgBg(objRS2("LOTIDAScreenDonated"))
							                     elseif Len(objRS2("LOTCurrentIDAScreen"))>0 then
							                         objRS("DaysScreening") = objRS2("LOTCurrentIDAScreen")
							                         response.write chgBg(objRS2("LOTCurrentIDAScreen"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                                 if len(objRS2("LOTRoiReceived"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTRoiReceived")
							                         response.write chgBg(objRS2("LOTRoiReceived"))
                                                 elseif len(objRS2("MDReviewDate"))>0 and Len(objRS2("LOTRoiReceivedIntake"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTRoiReceivedIntake")
							                         response.write chgBg(objRS2("LOTRoiReceivedIntake"))
							                     elseif len(objRS2("StartWorkupDate"))>0 and Len(objRS2("LOTRoiReceivedWorkup"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTRoiReceivedWorkup")
							                         response.write chgBg(objRS2("LOTRoiReceivedWorkup"))
							                     elseif len(objRS2("DonorAppointDate"))>0 and Len(objRS2("LOTRoiReceivedMedEval"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTRoiReceivedMedEval")
							                         response.write chgBg(objRS2("LOTRoiReceivedMedEval"))
							                     elseif len(objRS2("CommitteeDate"))>0 and Len(objRS2("LOTRoiReceivedSelection"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTRoiReceivedSelection")
							                         response.write chgBg(objRS2("LOTRoiReceivedSelection"))
							                     elseif len(objRS2("PreOpDate"))>0 and Len(objRS2("LOTRoiReceivedPreOp"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTRoiReceivedPreOp")
							                         response.write chgBg(objRS2("LOTRoiReceivedPreOp"))
							                     elseif len(objRS2("OpDate"))>0 and Len(objRS2("LOTRoiReceivedDonated"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTRoiReceivedDonated")
							                         response.write chgBg(objRS2("LOTRoiReceivedDonated"))
							                     elseif Len(objRS2("LOTCurrentRoiReceived"))>0 then
							                         objRS("DaysRoiReceived") = objRS2("LOTCurrentRoiReceived")
							                         response.write chgBg(objRS2("LOTCurrentRoiReceived"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                                 if len(objRS2("LOTRecReceived"))>0 then
							                         objRS("DaysRecReceived") = objRS2("LOTRecReceived")
							                         response.write chgBg(objRS2("LOTRecReceived"))
							                     elseif len(objRS2("StartWorkupDate"))>0 and Len(objRS2("LOTRecReceivedWorkup"))>0 then
							                         objRS("DaysRecReceived") = objRS2("LOTRecReceivedWorkup")
							                         response.write chgBg(objRS2("LOTRecReceivedWorkup"))
							                     elseif len(objRS2("DonorAppointDate"))>0 and Len(objRS2("LOTRecReceivedMedEval"))>0 then
							                         objRS("DaysRecReceived") = objRS2("LOTRecReceivedMedEval")
							                         response.write chgBg(objRS2("LOTRecReceivedMedEval"))
							                     elseif len(objRS2("CommitteeDate"))>0 and Len(objRS2("LOTRecReceivedSelection"))>0 then
							                         objRS("DaysRecReceived") = objRS2("LOTRecReceivedSelection")
							                         response.write chgBg(objRS2("LOTRecReceivedSelection"))
							                     elseif len(objRS2("PreOpDate"))>0 and Len(objRS2("LOTRecReceivedPreOp"))>0 then
							                         objRS("DaysRecReceived") = objRS2("LOTRecReceivedPreOp")
							                         response.write chgBg(objRS2("LOTRecReceivedPreOp"))
							                     elseif len(objRS2("OpDate"))>0 and Len(objRS2("LOTRecReceivedDonated"))>0 then
							                         objRS("DaysRecReceived") = objRS2("LOTRecReceivedDonated")
							                         response.write chgBg(objRS2("LOTRecReceivedDonated"))
							                     elseif Len(objRS2("LOTCurrentRecReceived"))>0 then
							                         objRS("DaysRecReceived") = objRS2("LOTCurrentRecReceived")
							                         response.write chgBg(objRS2("LOTCurrentRecReceived"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                                 if len(objRS2("LOTIntake"))>0 then
                                                     objRS("DaysIntake") = objRS2("LOTIntake")
						                            response.write chgBg(objRS2("LOTIntake"))
							                     elseif len(objRS2("DonorAppointDate"))>0 and Len(objRS2("LOTIntakeMedEval"))>0 then
						                             objRS("DaysIntake") =objRS2("LOTIntakeMedEval")
							                         response.write chgBg(objRS2("LOTIntakeMedEval"))
							                     elseif len(objRS2("CommitteeDate"))>0 and Len(objRS2("LOTIntakeSelection"))>0 then
							                         objRS("DaysIntake") = objRS2("LOTIntakeSelection")
							                         response.write chgBg(objRS2("LOTIntakeSelection"))
							                     elseif len(objRS2("PreOpDate"))>0 and Len(objRS2("LOTIntakePreOp"))>0 then
							                         objRS("DaysIntake") = objRS2("LOTIntakePreOp")
							                         response.write chgBg(objRS2("LOTIntakePreOp"))
							                     elseif len(objRS2("OpDate"))>0 and Len(objRS2("LOTIntakeDonated"))>0 then
							                         objRS("DaysIntake") = objRS2("LOTIntakeDonated")
							                         response.write chgBg(objRS2("LOTIntakeDonated"))
							                     elseif Len(objRS2("LOTCurrentIntake"))>0 then
							                         objRS("DaysIntake") = objRS2("LOTCurrentIntake")
							                         response.write chgBg(objRS2("LOTCurrentIntake"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                                 if len(objRS2("LOTWorkup"))>0 then
                                                     objRS("DaysWorkup") = objRS2("LOTWorkup")
						                             response.write chgBg(objRS2("LOTWorkup"))
							                     elseif len(objRS2("CommitteeDate"))>0 and Len(objRS2("LOTWorkupSelection"))>0 then
							                         objRS("DaysWorkup") = objRS2("LOTWorkupSelection")
						                             response.write chgBg(objRS2("LOTWorkupSelection"))
							                     elseif len(objRS2("PreOpDate"))>0 and Len(objRS2("LOTWorkupPreOp"))>0 then
							                         objRS("DaysWorkup") =  objRS2("LOTWorkupPreOp")
						                             response.write chgBg(objRS2("LOTWorkupPreOp"))
							                     elseif len(objRS2("OpDate"))>0 and Len(objRS2("LOTWorkupDonated"))>0 then
							                         objRS("DaysWorkup") = objRS2("LOTWorkupDonated")
						                             response.write chgBg(objRS2("LOTWorkupDonated"))
							                     elseif Len(objRS2("LOTCurrentWorkup"))>0 then
							                         objRS("DaysWorkup") = objRS2("LOTCurrentWorkup")
						                             response.write chgBg(objRS2("LOTCurrentWorkup"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                                 if len(objRS2("LOTMedEval"))>0 then
                                                     objRS("DaysEvaluation") =  objRS2("LOTMedEval")
						                             response.write chgBg(objRS2("LOTMedEval"))
							                     elseif len(objRS2("PreOpDate"))>0 and Len(objRS2("LOTMedEvalPreOp"))>0 then
							                         objRS("DaysEvaluation") =  objRS2("LOTMedEvalPreOp")
						                             response.write chgBg(objRS2("LOTMedEvalPreOp"))
							                     elseif len(objRS2("OpDate"))>0 and Len(objRS2("LOTMedEvalDonated"))>0 then
							                         objRS("DaysEvaluation") =  objRS2("LOTMedEvalDonated")
						                             response.write chgBg(objRS2("LOTMedEvalDonated"))
							                     elseif len(objRS2("LOTCurrentMedEval"))>0 then
							                         objRS("DaysEvaluation") =  objRS2("LOTCurrentMedEval")
						                             response.write chgBg(objRS2("LOTCurrentMedEval"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                                 if len(objRS2("LOTSelection"))>0 then
                                                     objRS("DaysSelection") = objRS2("LOTSelection")
							                         response.write chgBg(objRS2("LOTSelection"))
							                     elseif len(objRS2("OpDate"))>0 and Len(objRS2("LOTSelectionDonated"))>0 then
							                         objRS("DaysSelection") =  objRS2("LOTSelectionDonated")
							                         response.write chgBg(objRS2("LOTSelectionDonated"))
							                     elseif Len(objRS2("LOTCurrentSelection"))>0 then
							                         objRS("DaysSelection") =  objRS2("LOTCurrentSelection")
							                         response.write chgBg(objRS2("LOTCurrentSelection"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                                 if Len(objRS2("LOTPreOp"))>0 then
                                                     objRS("DaysPreOp") = objRS2("LOTPreOp")
							                         response.write chgBg(objRS2("LOTPreOp"))
							                     elseif Len(objRS2("LOTCurrentPreOp"))>0 then
							                         objRS("DaysPreOp") = objRS2("LOTCurrentPreOp")
							                         response.write chgBg(objRS2("LOTCurrentPreOp"))
							                     else
							                     	 response.write ">"
							                     end If
Response.write "</td>"
Response.write "<td"
                                 				 if Len(objRS2("LOTDonated"))>0 then
                              						 objRS("DaysDonated") = objRS2("LOTDonated")
                              						 response.write chgBg(objRS2("LOTDonated"))
							                     else
							                     	 response.write ">"
                              					 end If
Response.write "</td>"

objRS.Update

objRS1.MoveNext
Response.write "</tr>"
Loop
objRS2.Close
Set objRS2 = Nothing


%>
</table>
<%


objRS.MoveFirst
Do While not objRS.EOF
Sum = Sum + objRS("DaysReferral")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysReferral = Round(Sum/objRS.RecordCount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysScreening"))>0 then icount=icount+1
Sum = Sum + objRS("DaysScreening")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysScreening = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysRoiReceived"))>0 then icount=icount+1
Sum = Sum + objRS("DaysRoiReceived")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysRoiReceived = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysRecReceived"))>0 then icount=icount+1
Sum = Sum + objRS("DaysRecReceived")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysRecReceived = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysIntake"))>0 then icount=icount+1
Sum = Sum + objRS("DaysIntake")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysIntake = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysWorkup"))>0 then icount=icount+1
Sum = Sum + objRS("DaysWorkup")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysWorkup = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysEvaluation"))>0 then icount=icount+1
Sum = Sum + objRS("DaysEvaluation")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysEvaluation = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysSelection"))>0 then icount=icount+1
Sum = Sum + objRS("DaysSelection")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysSelection = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysPreOp"))>0 then icount=icount+1
Sum = Sum + objRS("DaysPreOp")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysPreOp = Round(Sum/icount,0)

Sum=0
icount=0
objRS.MoveFirst
Do While not objRS.EOF
if Len(objRS("DaysDonated"))>0 then icount=icount+1
Sum = Sum + objRS("DaysDonated")
objRS.MoveNext
Loop
if sum<>0 then MeanDaysDonated = Round(Sum/icount,0)


'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

objRS.Close
Set objRS = Nothing%>
<br/>
<br/>
<center><font size=+1>Kidney Living Donors Funnel Report by Phase for New Referrals between <%=Request("txtStart")%> and <%=Request("txtEnd")%> as of <%=Date%></font></center>
<br>
<br>
<%'For New Referral Phase
Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentNewReferral) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"' "
strOpen = strOpen & " and IDAScreenDate is null and RoiReceivedDate is null and RecReceivedDate is null and MDReviewDate is null and StartWorkupDate is null and DonorAppointDate is null and CommitteeDate is null and PreOpDate is null and OpDate is null"
objRS1.Open strOpen , Oconn, 1, 3
%>
<%'For Screening Phase
Set objRS2 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentIDAScreen) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and IDAScreenDate is not null and RoiReceivedDate is null and RecReceivedDate is null and MDReviewDate is null and StartWorkupDate is null and DonorAppointDate is null and CommitteeDate is null and PreOpDate is null and OpDate is null"
objRS2.Open strOpen , Oconn, 1, 3
%>
<%'For RoiReceived Phase
Set objRS3 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentRoiReceived) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and RoiReceivedDate is not null and RecReceivedDate is null and MDReviewDate is null and StartWorkupDate is null and DonorAppointDate is null and CommitteeDate is null and PreOpDate is null and OpDate is null"
objRS3.Open strOpen , Oconn, 1, 3
%>
<%'For RecReceived Phase
Set objRS4 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentRecReceived) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and RecReceivedDate is not null and MDReviewDate is null and StartWorkupDate is null and DonorAppointDate is null and CommitteeDate is null and PreOpDate is null and OpDate is null"
objRS4.Open strOpen , Oconn, 1, 3
%>
<%'For Intake Phase
Set objRS5 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentIntake) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and MDReviewDate is not null and StartWorkupDate is null and DonorAppointDate is null and CommitteeDate is null and PreOpDate is null and OpDate is null"
objRS5.Open strOpen , Oconn, 1, 3
%>
<%'For Workup Phase
Set objRS6 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentWorkup) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and StartWorkupDate is not null and DonorAppointDate is null and CommitteeDate is null and PreOpDate is null and OpDate is null  "
objRS6.Open strOpen , Oconn, 1, 3
%>
<%'For MedEval Phase
Set objRS7 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentMedEval) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and DonorAppointDate is not null and CommitteeDate is null and PreOpDate is null and OpDate is null   "
objRS7.Open strOpen , Oconn, 1, 3
%>
<%'For Selection Phase
Set objRS8 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentSelection) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and CommitteeDate is not null and PreOpDate is null and OpDate is null  "
objRS8.Open strOpen , Oconn, 1, 3
%>
<%'For Preop Phase
Set objRS9 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentPreOp) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and PreOpDate is not null and OpDate is null  "
objRS9.Open strOpen , Oconn, 1, 3
%>
<%'For Donated Phase
Set objRS10 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTDonated) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney' and ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'  "
strOpen = strOpen & " and OpDate is not null  "
objRS10.Open strOpen , Oconn, 1, 3
%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >Phase x</th>
<th># Donors<br />(for currently in phase x)</th>
<th>Avg Days in Phase <br />(for being through phase x)</th>
<th>Avg Days from Referral <br />(for currently in phase x)</th>
<th>Avg Days from Last Communication</th>

<tr>
<td>New Referral</td>
<td ><%=objRS1("numberRecord") %></td>
<td><%=MeanDaysReferral %></td>
<td><%=objRS1("AverageFromReferral") %></td>
<td><%=objRS1("AverageComm") %></td>
</tr>
<tr>
<td>Screening Completed</td>
<td ><%=objRS2("numberRecord") %></td>
<td><%=MeanDaysScreening%></td>
<td><%=objRS2("AverageFromReferral") %></td>
<td><%=objRS2("AverageComm") %></td>
</tr>
<tr>
<td>ROI Received</td>
<td ><%=objRS3("numberRecord") %></td>
<td><%=MeanDaysRoiReceived%></td>
<td><%=objRS3("AverageFromReferral") %></td>
<td><%=objRS3("AverageComm") %></td>
</tr>
<tr>
<td>Records Received</td>
<td ><%=objRS4("numberRecord") %></td>
<td><%=MeanDaysRecReceived%></td>
<td><%=objRS4("AverageFromReferral") %></td>
<td><%=objRS4("AverageComm") %></td>
</tr>
<tr>
<td>Records Reviewed</td>
<td ><%=objRS5("numberRecord") %></td>
<td><%=MeanDaysIntake %></td>
<td><%=objRS5("AverageFromReferral") %></td>
<td><%=objRS5("AverageComm") %></td>
</tr>
<tr>
<td>Workup</td>
<td ><%=objRS6("numberRecord") %></td>
<td><%=MeanDaysWorkup %></td>
<td><%=objRS6("AverageFromReferral") %></td>
<td><%=objRS6("AverageComm") %></td>
</tr>
<tr>
<td>Evaluation</td>
<td ><%=objRS7("numberRecord") %></td>
<td><%=MeanDaysEvaluation%></td>
<td><%=objRS7("AverageFromReferral") %></td>
<td><%=objRS7("AverageComm") %></td>
</tr>
<tr>
<td>Selection</td>
<td ><%=objRS8("numberRecord") %></td>
<td><%=MeanDaysSelection %></td>
<td><%=objRS8("AverageFromReferral") %></td>
<td><%=objRS8("AverageComm") %></td>
</tr>
<tr>
<td>Pre-Op</td>
<td ><%=objRS9("numberRecord") %></td>
<td><%=MeanDaysPreOp %></td>
<td><%=objRS9("AverageFromReferral") %></td>
<td><%=objRS9("AverageComm") %></td>
</tr>
<tr>
<td>Donated</td>
<td ><%=objRS10("numberRecord") %></td>
<td><%=MeanDaysDonated%></td>
<td><%=objRS10("AverageFromReferral") %></td>
<td><%=objRS10("AverageComm") %></td>
</tr>
</table>
<%
If Request("ex") <> 1 Then Response.Write "</body></html>"
objRS1.Close
Set objRS1 = Nothing
objRS2.Close
Set objRS2 = Nothing
objRS3.Close
Set objRS3 = Nothing
objRS4.Close
Set objRS4 = Nothing
objRS5.Close
Set objRS5 = Nothing
objRS6.Close
Set objRS6 = Nothing
objRS7.Close
Set objRS7 = Nothing
objRS8.Close
Set objRS8 = Nothing
objRS9.Close
Set objRS9 = Nothing
objRS10.Close
Set objRS10 = Nothing
oConn.Close
Set oConn = Nothing

Function chgBg(val)
  If val < 0 Then
    chgBg = " bgcolor=#FF0000><b>" & val
  ElseIf val > 60 Then
    chgBg = " bgcolor=#90EE90><b>" & val
  Else
    chgBg = ">" & val
  End If
End Function
%>