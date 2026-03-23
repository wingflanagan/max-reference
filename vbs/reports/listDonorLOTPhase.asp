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
						<center><font size=+1>Kidney Living Donors in Phase <%= Request.Form("txtPhase")%> with Type <%If  Len(Request.Form("txtDonorAgreeDirected"))>0 then response.write "'Directed', "%><%If  Len(Request.Form("txtDonorAgreeSCH"))>0 then response.write "'SCH', "%><%If  Len(Request.Form("txtDonorAgreeNKR"))>0 then response.write "'NKR', "%><%If  Len(Request.Form("txtDonorAgreeNondirected"))>0 then response.write "'Non-directed', "%><%If  Len(Request.Form("txtDonorAgreeLocalLab"))>0 then response.write "'Local Lab', "%> <%If  Len(Request.Form("txtDonorAgreeOutsideLab"))>0 then response.write "'Outside Lab', "%> <%If  Len(Request.Form("txtDonorAgreeOutsideEval"))>0 then response.write "'Outside eval', "%>  and Status <%= Request.Form("txtStatus")%>
						<br />as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

if Len(Request.Form("txtDonorAgreeDirected"))=0 and len(Request.Form("txtDonorAgreeSCH"))=0 and len(Request.Form("txtDonorAgreeNKR"))=0 and len(Request.Form("txtDonorAgreeNondirected"))=0 and len(Request.Form("txtDonorAgreeLocalLab"))=0 and len(Request.Form("txtDonorAgreeOutsideLab"))=0 and len(Request.Form("txtDonorAgreeOutsideEval"))=0	then
strOpen = "Select * from max_adm.qLKDFLow where Organ='Kidney'  "
Else
strOpen = "Select * from max_adm.qLKDFLow where Organ='Kidney' and (DonorAgree like '"&DonorTypeDirected&"' or DonorAgree like '"&DonorTypeSCH&"' or DonorAgree like '"&DonorTypeNKR&"' or DonorAgree like '"&DonorTypeNondirected&"' or DonorAgree like '"&DonorTypeLocalLab&"' or DonorAgree like '"&DonorTypeOutsideLab&"' or DonorAgree like '"&DonorTypeOutsideEval&"')  "
End If

If Len(Request.Form("txtStatus"))>0 then
	If Request.Form("txtPhase")="NewReferral" then
	strOpen = strOpen & " and MDReviewDate is null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus  in ("&Request.Form("txtStatus")&") order by LOTCurrentNewReferral desc "
	elseif Request.Form("txtPhase")="Intake" then
	strOpen = strOpen & " and  MDReviewDate is not null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus  in ("&Request.Form("txtStatus")&") order by LOTCurrentIntake desc "
	elseif Request.Form("txtPhase")="WUSchedule" then
	strOpen = strOpen & " and  WUScheduleDate is not null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus  in ("&Request.Form("txtStatus")&") order by LOTCurrentWUSchedule desc "
	elseif Request.Form("txtPhase")="Workup" then
	strOpen = strOpen & " and  StartWorkupDate is not null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus  in ("&Request.Form("txtStatus")&") order by LOTCurrentWorkup desc "
	elseif Request.Form("txtPhase")="MedEval" then
	strOpen = strOpen & " and DonorAppointDate is not null and  SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus  in ("&Request.Form("txtStatus")&") order by LOTCurrentMedEval desc "
	elseif Request.Form("txtPhase")="SurgEval" then
	strOpen = strOpen & " and SurgeonAppointDate is not null and CommitteeDate is null and ORScheduleDate is null  and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") order by LOTCurrentSurgEval desc "
	elseif Request.Form("txtPhase")="Selection" then
	strOpen = strOpen & " and CommitteeDate is not null and ORScheduleDate is null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") order by LOTCurrentSelection desc "
	elseif Request.Form("txtPhase")="ORSchedule" then
	strOpen = strOpen & " and ORScheduleDate is not null and ClinicDate is null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") order by LOTCurrentORSchedule desc "
	elseif Request.Form("txtPhase")="Preop" then
	strOpen = strOpen & " and ClinicDate is not null and OpDate is null and PatientStatus in ("&Request.Form("txtStatus")&") order by LOTCurrentPreop desc "
	elseif Request.Form("txtPhase")="Donated" then
	strOpen = strOpen & " and OpDate is not null and PatientStatus in ("&Request.Form("txtStatus")&") order by LOTCurrentDonated desc "
	End If
Else
    If Request.Form("txtPhase")="NewReferral" then
	strOpen = strOpen & " and MDReviewDate is null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  order by LOTCurrentNewReferral desc "
	elseif Request.Form("txtPhase")="Intake" then
	strOpen = strOpen & " and  MDReviewDate is not null and  WUScheduleDate is null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  order by LOTCurrentIntake desc "
	elseif Request.Form("txtPhase")="WUSchedule" then
	strOpen = strOpen & " and  WUScheduleDate is not null and StartWorkupDate is null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  order by LOTCurrentWUSchedule desc "
	elseif Request.Form("txtPhase")="Workup" then
	strOpen = strOpen & " and  StartWorkupDate is not null and DonorAppointDate is null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  order by LOTCurrentWorkup desc "
	elseif Request.Form("txtPhase")="MedEval" then
	strOpen = strOpen & " and DonorAppointDate is not null and SurgeonAppointDate is null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  order by LOTCurrentMedEval desc "
	elseif Request.Form("txtPhase")="SurgEval" then
	strOpen = strOpen & " and SurgeonAppointDate is not null and CommitteeDate is null and ORScheduleDate is null and ClinicDate is null and OpDate is null  order by LOTCurrentSurgEval desc "
	elseif Request.Form("txtPhase")="Selection" then
	strOpen = strOpen & " and CommitteeDate is not null and ORScheduleDate is null and ClinicDate is null and OpDate is null  order by LOTCurrentSelection desc "
	elseif Request.Form("txtPhase")="ORSchedule" then
	strOpen = strOpen & " and ORScheduleDate is not null and ClinicDate is null and OpDate is null  order by LOTCurrentORSchedule desc "
	elseif Request.Form("txtPhase")="Preop" then
	strOpen = strOpen & " and ClinicDate is not null and  OpDate is null  order by LOTCurrentPreop desc "
	elseif Request.Form("txtPhase")="Donated" then
	strOpen = strOpen & " and OpDate is not null order by LOTCurrentDonated desc "
	End If
End If
objRS1.Open strOpen , Oconn, 1, 3
PersonCounter=0

If objRS1.EOF then	%>

<br /><br />NO RESPONSE

<%else %>


<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<th>Patient</th>
<th>U#</th>
<th>Donor Type</th>
<th>Donor Status</th>
<th>Current Phase</th>
<th>Start Date of Phase</th>
<th>#Days in Phase</th>

<th>Last Communication</th>
<%
Do while not objRS1.EOF
PersonCounter = PersonCounter+1

Set objRS2 =  Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select * from Communication where PatientID =" &objRS1("PatientID")& " order by CreationDate desc, ComDate desc ", Oconn, 1, 3%>

<tr>
<td><%=PersonCounter%></td>
<td ><a href="../Patient/summary.asp?ID=<%=objRS1("PatientID")%>" target="_blank"><%=objRS1("LastName")&", "&objRS1("FirstName")%></a></td>
<td><%=objRS1("HospitalNum") %>&nbsp;</td>
<td><%=objRS1("DonorAgree") %>&nbsp;</td>
<td><%=objRS1("PatientStatus") %>&nbsp;</td>
<td><%=Request.Form("txtPhase") %>&nbsp;</td>
<td><%=objRS1("Start"&Request.Form("txtPhase")&"") %>&nbsp;</td>
<td><%=objRS1("LOTCurrent"&Request.Form("txtPhase")&"") %>&nbsp;</td>
<td><%if not objRS2.EOF then response.write objRS2("ComDate")&": "&objRS2("Message") %>&nbsp;</td>
</tr>
<%
objRS2.Close
Set objRS2 = Nothing
objRS1.MoveNext
Loop%>
</table>

<%end If %>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
