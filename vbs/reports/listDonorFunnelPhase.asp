<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objRS6add
					Dim objRS7
					Dim objRS8
					Dim objRS3
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim ObjRS2add
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim PersonCounter
					Dim DonorTypeSCH
                    Dim DonorTypeDirected
                    Dim DonorTypeNKR
                    Dim DonorTypeNondirected
                    Dim DonorTypeLocalLab
                    Dim DonorTypeOutsideLab
                    Dim DonorTypeOutsideEval

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
					if len(Request.Form("txtDonorAgreeDirected"))>0 then
					DonorTypeDirected = Request.Form("txtDonorAgreeDirected")&"%"
					else
					DonorTypeDirected = "Other"
					End IF
					if len(Request.Form("txtDonorAgreeSCH"))>0 then
					DonorTypeSCH = "%"&Request.Form("txtDonorAgreeSCH")&"%"
					else
					DonorTypeSCH = "Other"
					End IF
					if len(Request.Form("txtDonorAgreeNKR"))>0 then
					DonorTypeNKR = "%"&Request.Form("txtDonorAgreeNKR")&"%"
					else
					DonorTypeNKR = "Other"
					End IF
					if len(Request.Form("txtDonorAgreeNondirected"))>0 then
					DonorTypeNondirected = "%"&Request.Form("txtDonorAgreeNondirected")&"%"
					else
					DonorTypeNondirected = "Other"
					End IF
					if len(Request.Form("txtDonorAgreeLocalLab"))>0 then
					DonorTypeLocalLab = "%"&Request.Form("txtDonorAgreeLocalLab")&"%"
					else
					DonorTypeLocalLab = "Other"
					End IF
					if len(Request.Form("txtDonorAgreeOutsideLab"))>0 then
					DonorTypeOutsideLab = "%"&Request.Form("txtDonorAgreeOutsideLab")&"%"
					else
					DonorTypeOutsideLab = "Other"
					End IF
                    if len(Request.Form("txtDonorAgreeOutsideEval"))>0 then
					DonorTypeOutsideEval = "%"&Request.Form("txtDonorAgreeOutsideEval")&"%"
					else
					DonorTypeOutsideEval = "Other"
					End IF


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Kidney Living Donors Funnel Report by Phase with Type <%If  Len(Request.Form("txtDonorAgreeDirected"))>0 then response.write "'Directed', "%><%If  Len(Request.Form("txtDonorAgreeSCH"))>0 then response.write "'SCH', "%><%If  Len(Request.Form("txtDonorAgreeNKR"))>0 then response.write "'NKR', "%><%If  Len(Request.Form("txtDonorAgreeNondirected"))>0 then response.write "'Non-directed', "%><%If  Len(Request.Form("txtDonorAgreeLocalLab"))>0 then response.write "'Local Lab', "%> <%If  Len(Request.Form("txtDonorAgreeOutsideLab"))>0 then response.write "'Outside Lab', "%> <%If  Len(Request.Form("txtDonorAgreeOutsideEval"))>0 then response.write "'Outside eval', "%>  and Status <%= Request.Form("txtStatus")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%'For New Referral Phase
Set objRS1 = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentNewReferral) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentNewReferral) as AverageInPhase, avg(LOTTotal) as AverageFromReferral from max_adm.qLKDFLow where Organ='Kidney'  and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and MDReviewDate is null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&")  "
Else
    strOpen = strOpen & " and MDReviewDate is null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  "
End If
objRS1.Open strOpen , Oconn, 1, 3
%>

<%'For Intake Phase
Set objRS2 = Server.CreateObject("ADODB.Recordset")

if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentIntake) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentIntake) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and  MDReviewDate is not null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") "
    Else
    strOpen = strOpen & " and  MDReviewDate is not null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  "
	End If
objRS2.Open strOpen , Oconn, 1, 3
%>
<%'For WU Scheduling Phase
Set objRS2add = Server.CreateObject("ADODB.Recordset")

if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentWUSchedule) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentWUSchedule) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and  WUScheduleDate is not null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") "
    Else
    strOpen = strOpen & " and  WUScheduleDate is not null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  "
	End If
objRS2add.Open strOpen , Oconn, 1, 3
%>
<%'For Workup Phase
Set objRS3 = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0	and len(Request.Form("txtDonorAgreeOutsideEval"))=0 then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentWorkup) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney' "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentWorkup) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney' and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and  StartWorkupDate is not null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&")  "
 Else
   strOpen = strOpen & " and  StartWorkupDate is not null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  "
	End If
objRS3.Open strOpen , Oconn, 1, 3
%>
<%'For MedEval Phase
Set objRS4 = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentMedEval) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentMedEval) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and DonorAppointDate is not null and  SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&")  "
	Else
  strOpen = strOpen & " and DonorAppointDate is not null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null   "
	End If
objRS4.Open strOpen , Oconn, 1, 3
%>
<%'For SurgEval Phase
Set objRS5 = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentSurgEval) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentSurgEval) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney' and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and SurgeonAppointDate is not null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&")  "
	Else
  strOpen = strOpen & " and SurgeonAppointDate is not null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null "
	End If
objRS5.Open strOpen , Oconn, 1, 3
%>
<%'For Selection Phase
Set objRS6 = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentSelection) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentSelection) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney' and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and CommitteeDate is not null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") "
	Else
  strOpen = strOpen & " and CommitteeDate is not null and ORScheduleDate is null and ClinicDate is null and OpDate is null  "
		End If
objRS6.Open strOpen , Oconn, 1, 3
%>
<%'For OR Scheduling Phase
Set objRS6add = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentORSchedule) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentORSchedule) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney' and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and ORScheduleDate is not null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") "
	Else
  strOpen = strOpen & " and ORScheduleDate is not null and ClinicDate is null and OpDate is null  "
		End If
objRS6add.Open strOpen , Oconn, 1, 3
%>
<%'For Preop Phase
Set objRS7 = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentPreOp) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentPreOp) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and ClinicDate is not null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") "
	Else
  strOpen = strOpen & " and ClinicDate is not null and  OpDate is null  "
    End If
objRS7.Open strOpen , Oconn, 1, 3
%>
<%'For Donated Phase
Set objRS8 = Server.CreateObject("ADODB.Recordset")
if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentDonated) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select avg(LOTLastCommunication) as AverageComm,Count(patientID) as numberRecord, avg(LOTCurrentDonated) as AverageInPhase, avg(LOTTotal) as AverageFromReferral  from max_adm.qLKDFLow where Organ='Kidney' and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	strOpen = strOpen & " and OpDate is not null and PatientStatus in ("&Request.Form("txtStatus")&")  "
	Else
  strOpen = strOpen & " and OpDate is not null  "
 End If
objRS8.Open strOpen , Oconn, 1, 3
%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >Phase</th>
<th># Donors</th>
<th>Avg Days in Phase</th>
<th>Avg Days from Referral</th>
<th>Avg Days from Last Communication</th>

<tr>
<td>New Referral</td>
<td ><%=objRS1("numberRecord") %></td>
<td><%=objRS1("AverageInPhase") %>&nbsp;</td>
<td><%=objRS1("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS1("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>Intake</td>
<td ><%=objRS2("numberRecord") %></td>
<td><%=objRS2("AverageInPhase") %>&nbsp;</td>
<td><%=objRS2("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS2("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>WU Scheduling</td>
<td ><%=objRS2add("numberRecord") %></td>
<td><%=objRS2add("AverageInPhase") %>&nbsp;</td>
<td><%=objRS2add("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS2add("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>Workup</td>
<td ><%=objRS3("numberRecord") %></td>
<td><%=objRS3("AverageInPhase") %>&nbsp;</td>
<td><%=objRS3("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS3("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>Medical Eval</td>
<td ><%=objRS4("numberRecord") %></td>
<td><%=objRS4("AverageInPhase") %>&nbsp;</td>
<td><%=objRS4("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS4("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>Surgical Eval</td>
<td ><%=objRS5("numberRecord") %></td>
<td><%=objRS5("AverageInPhase") %>&nbsp;</td>
<td><%=objRS5("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS5("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>Selection</td>
<td ><%=objRS6("numberRecord") %></td>
<td><%=objRS6("AverageInPhase") %>&nbsp;</td>
<td><%=objRS6("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS6("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>OR Scheduling</td>
<td ><%=objRS6add("numberRecord") %></td>
<td><%=objRS6add("AverageInPhase") %>&nbsp;</td>
<td><%=objRS6add("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS6add("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>Pre Op</td>
<td ><%=objRS7("numberRecord") %></td>
<td><%=objRS7("AverageInPhase") %>&nbsp;</td>
<td><%=objRS7("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS7("AverageComm") %>&nbsp;</td>
</tr>
<tr>
<td>Donated</td>
<td ><%=objRS8("numberRecord") %></td>
<td><%=objRS8("AverageInPhase") %>&nbsp;</td>
<td><%=objRS8("AverageFromReferral") %>&nbsp;</td>
<td><%=objRS8("AverageComm") %>&nbsp;</td>
</tr>

</table>




<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
objRS2.Close
Set objRS2 = Nothing
objRS2add.Close
Set objRS2add = Nothing
objRS3.Close
Set objRS3 = Nothing
objRS4.Close
Set objRS4 = Nothing
objRS5.Close
Set objRS5 = Nothing
objRS6.Close
Set objRS6 = Nothing
objRS6add.Close
Set objRS6add = Nothing
objRS7.Close
Set objRS7 = Nothing
objRS8.Close
Set objRS8 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
