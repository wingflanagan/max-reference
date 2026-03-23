<%Option Explicit%>
<html>
<head><title>Active Referral Shortcuts</title></head>
<body bgcolor=white style='font:10pt Arial'>
<p><b>Active Referral Shortcuts
<%Dim conn_max,rs,maxUrl,patientId,MRN,rec1
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
maxUrl = Session("max2Url")
patientId = Request("ID")
rec1 = True
Set rs = conn_max.Execute("SELECT MRN='U'+Replace(HospitalNum,'-',''),LastName+', '+FirstName+' '+isnull(MiddleName,'')" & _
" FROM PatientDemographic" & _
" WHERE PatientID = " & patientId & _
" AND PatientStatus not like 'Died%' AND HeartPatientStatus not like 'Died%' AND LungPatientStatus not like 'Died%'")
If Not rs.EOF Then
	MRN = rs(0)
	Response.Write " for " & rs(1) & " " & MRN & "</b></p>"
Else
	Response.Write "</p><p><font color=red>patient is deceased</font></b></p>"
	Response.End
End If
rs.Close
Set rs = Nothing%>
<table cellpadding=2 cellspacing=0 border=1 style='font:10pt Arial'>
<tr bgcolor=lightyellow><td align=center>Info</td><td align=center>Link</td></tr>
<%
Set rs = conn_max.Execute("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),w.ReferralID,w.Organ,c.Committee,t.TxDate" & _
" FROM PatientDemographic d LEFT JOIN Transplants t ON d.PatientID = t.PatientID AND t.TxDate = (SELECT MAX(t1.TxDate) FROM Transplants t1 WHERE t.PatientID = t1.PatientID)" & _
",Workup w LEFT JOIN CommitteeConf c ON w.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM CommitteeConf c1 WHERE c.ReferralID = c1.ReferralID)" & _
" WHERE d.PatientID = " & patientId & _
" AND d.PatientType != 'Donor'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.Status != 'Inactive'" & _
" AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM Workup w1 WHERE w.PatientID = w1.PatientID AND w.Organ = w1.Organ AND w1.Status != 'Inactive')" & _
" ORDER BY w.ReferralDate desc")
Do While Not rs.EOF
    If rec1 Then%>
		<tr><td nowrap>Financial</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=insur&MRN=<%=MRN%>&page=vbs/patient/insurance1.asp&ID=<%=patientId%>>Insurance</a></td></tr>
    	<tr><td nowrap>Regulatory/Policy</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=txc&MRN=<%=MRN%>&page=vbs/nursing/regulation.asp&ID=<%=patientId%>>Tx Regulatory / Regulation/Policy</a></td></tr>
        <tr><td nowrap>Vaccine Due Dates</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=infp&MRN=<%=MRN%>&page=vbs/ID/InfectiousDisease.asp&ID=<%=patientId%>>Infectious Disease / Assessment</a></td></tr>
        <tr><td nowrap>Social Work</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=swfup&MRN=<%=MRN%>&page=vbs/patient/SWFollowup.asp&ID=<%=patientId%>>SW Follow-up</a></td></tr>
        <tr><td nowrap>Reminders</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=remind&MRN=<%=MRN%>&page=vbs/patient/reminderLog.asp&ID=<%=patientId%>>Reminders</a></td></tr>
    <%End If%>
    <tr><td nowrap><%=rs("Organ")%> Workup Status Checklist</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=wu&MRN=<%=MRN%>&page=vbs/wustatus/wuPerReferral.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>W/U Status</a></td></tr>
    <tr><td nowrap><%=rs("Organ")%> Surgeon Evaluation</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/pre-tx/surgeonEval.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Surgeon Evaluation</a></td></tr>
    <tr><td nowrap><%=rs("Organ")%> Surgeon Talk</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/pre-tx/surgeonTalk.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Surgeon Talk</a></td></tr>
    <%If Len(rs("Committee")) > 0 Then%>
        <tr><td nowrap><%=rs("Organ")%> Committee Review</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/pre-tx/preTxOutcome.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Tx Committee</a></td></tr>
    <%End If
    If rs("Organ") = "Liver" Then%>
        <tr><td nowrap>Liver Tumor Board</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=hep&MRN=<%=MRN%>&page=vbs/hepatology/LiverTumorPresentations.asp&ID=<%=patientId%>>Liver Tumor Board</a></td></tr>
    <%Else%>
    	<tr><td nowrap><%=rs("Organ")%> PRA</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/pre-tx/organMatch.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Organ Matching</a></td></tr>
    <%End If
    If Len(rs("TxDate")) > 0 And rec1 Then%>
        <tr><td nowrap>Immunosup MD Review</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=immunp&page=immunosup.aspx&MRN=<%=MRN%>&ID=<%=patientId%>&app=>Immunosup / MD Review</a></td></tr>
        <tr><td nowrap>Immunosup Medication</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=med&MRN=<%=MRN%>&page=vbs/patient/medication.asp&ID=<%=patientId%>>Medication / Tx</a></td></tr>
    <%End If
  	rec1 = False
    rs.MoveNext
Loop
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),w.ReferralID,w.Organ,c.Committee" & _
" FROM PatientDemographic d,Workup w" & _
" LEFT JOIN CommitteeConf c ON w.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM CommitteeConf c1 WHERE c.ReferralID = c1.ReferralID)" & _
" WHERE d.PatientID = " & patientId & _
" AND d.PatientType = 'Donor'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.Status != 'Inactive'" & _
" AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM Workup w1 WHERE w.PatientID = w1.PatientID AND w.Organ = w1.Organ AND w1.Status != 'Inactive')" & _
" ORDER BY w.ReferralDate desc")
Do While Not rs.EOF
    If rec1 Then%>
		<tr><td nowrap>Financial</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=insur&MRN=<%=MRN%>&page=vbs/patient/insurance1.asp&ID=<%=patientId%>>Insurance</a></td></tr>
    	<tr><td nowrap>Social Work</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=swfup&MRN=<%=MRN%>&page=vbs/patient/SWFollowup.asp&ID=<%=patientId%>>SW Follow-up</a></td></tr>
    <%End If%>
    <tr><td nowrap><%=rs("Organ")%> Workup</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=wu&MRN=<%=MRN%>&page=vbs/wustatus/donorIntakeScreen.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>W/U Status / Donor Candidate</a></td></tr>
    <tr><td nowrap><%=rs("Organ")%> Surgeon Evaluation</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/pre-tx/surgeonEval.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Surgeon Evaluation</a></td></tr>
    <tr><td nowrap><%=rs("Organ")%> Surgeon Talk</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/pre-tx/surgeonTalk.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Surgeon Talk</a></td></tr>
    <%If Len(rs("Committee")) > 0 Then%>
        <tr><td nowrap><%=rs("Organ")%> Committee Review</td><td nowrap><a target=_blank href=<%=maxUrl%>default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/pre-tx/preTxOutcome.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Tx Committee</a></td></tr>
    <%End If
  	rec1 = False
    rs.MoveNext
Loop
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),w.ReferralID,c.Committee,t.TxDate" & _
" FROM PatientDemographic d LEFT JOIN HeartTransplants t ON d.PatientID = t.PatientID AND t.TxDate = (SELECT MAX(t1.TxDate) FROM HeartTransplants t1 WHERE t.PatientID = t1.PatientID)" & _
",WorkupHeart w LEFT JOIN max_adm.HeartCommitteeConf c ON w.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM max_adm.HeartCommitteeConf c1 WHERE c.ReferralID = c1.ReferralID)" & _
" WHERE d.PatientID = " & patientId & _
" AND d.PatientID = w.PatientID" & _
" AND w.Status != 'Inactive'" & _
" ORDER BY w.ReferralDate desc")
If Not rs.EOF Then%>
	<tr><td nowrap>Heart Financial</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=insur&MRN=<%=MRN%>&page=vbs/heart/patient/insurance1.asp&ID=<%=patientId%>>Insurance</a></td></tr>
    <tr><td nowrap>Heart Regulatory/Policy</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=reg&MRN=<%=MRN%>&page=vbs/heart/nursing/regulation.asp&ID=<%=patientId%>>Regulation/Policy</a></td></tr>
    <tr><td nowrap>Heart MCS/VAD Implants</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/heart/pre-tx/medHx.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Med Hx/Clinical Info</a></td></tr>
    <tr><td nowrap>Heart PRA</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/heart/pre-tx/organMatch.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Organ Matching</a></td></tr>
    <tr><td nowrap>Heart Surgeon Evaluation</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/heart/pre-tx/surgeonEval.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Surgeon Evaluation</a></td></tr>
    <tr><td nowrap>Heart Surgeon Talk</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/heart/pre-tx/surgeonTalk.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Surgeon Talk</a></td></tr>
    <tr><td nowrap>Heart Social Work</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=social&MRN=<%=MRN%>&page=vbs/heart/patient/sipatList.asp&ID=<%=patientId%>>Social Work</a></td></tr>
    <%If Len(rs("Committee")) > 0 Then%>
        <tr><td nowrap>Heart Committee Review</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/heart/pre-tx/preTxOutcome.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Tx Committee</a></td></tr>
    <%End If%>
    <tr><td nowrap>Heart Vaccine Due Dates</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=infp&MRN=<%=MRN%>&page=vbs/heart/ID/InfectiousDisease.asp&ID=<%=patientId%>>Infectious Disease</a></td></tr>
    <%If Len(rs("TxDate")) > 0 Then%>
        <tr><td nowrap>Heart Immunosup MD Review</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=immunp&page=immunosup.aspx&MRN=<%=MRN%>&ID=<%=patientId%>&app=heart>Immunosup / MD Review</a></td></tr>
        <tr><td nowrap>Heart Immunosup Medication</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=med&MRN=<%=MRN%>&page=vbs/heart/patient/medication.asp&ID=<%=patientId%>>Medication / Tx</a></td></tr>
        <tr><td nowrap>Heart Reminders</td><td nowrap><a target=_blank href=<%=maxUrl%>heart/default.aspx?tab=remind&MRN=<%=MRN%>&page=vbs/heart/patient/reminderLog.asp&ID=<%=patientId%>>Reminders</a></td></tr>
    <%End If
End If
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),w.ReferralID,c.Committee,t.TxDate" & _
" FROM PatientDemographic d LEFT JOIN LungTransplants t ON d.PatientID = t.PatientID AND t.TxDate = (SELECT MAX(t1.TxDate) FROM LungTransplants t1 WHERE t.PatientID = t1.PatientID)" & _
",WorkupLung w LEFT JOIN LungCommitteeConf c ON w.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM LungCommitteeConf c1 WHERE c.ReferralID = c1.ReferralID)" & _
" WHERE d.PatientID = " & patientId & _
" AND d.PatientID = w.PatientID" & _
" AND w.Status != 'Inactive'" & _
" ORDER BY w.ReferralDate desc")
If Not rs.EOF Then%>
	<tr><td nowrap>Lung Financial</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=insur&MRN=<%=MRN%>&page=vbs/lung/patient/insurance1.asp&ID=<%=patientId%>>Insurance</a></td></tr>
    <tr><td nowrap>Lung Workup Status Checklist</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=wu&MRN=<%=MRN%>&page=vbs/lung/wustatus/wuPerReferral.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>W/U Status / Pre-Consult</a></td></tr>
    <tr><td nowrap>Lung PRA</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/lung/pre-tx/organMatch.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Organ Matching</a></td></tr>
    <tr><td nowrap>Lung Surgeon Evaluation</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/lung/pre-tx/surgeonTalk.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Surgeon Evaluation</a></td></tr>
    <tr><td nowrap>Lung Social Work</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=sw&MRN=<%=MRN%>&page=vbs/lung/patient/sipatList.asp&ID=<%=patientId%>>Social Work / SIPAT</a></td></tr>
    <tr valign=top><td nowrap>Lung Psychiatric Tests</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=sw&MRN=<%=MRN%>&page=vbs/lung/patient/otpsiListPre.asp&ID=<%=patientId%>>Social Work / Pre-Tx Psychiatry
    <br><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=sw&MRN=<%=MRN%>&page=vbs/lung/patient/otpsiListPost.asp&ID=<%=patientId%>>Social Work / Post-Tx Psychiatry</a></td></tr>
    <%If Len(rs("Committee")) > 0 Then%>
        <tr><td nowrap>Lung Committee Review</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=pretx&MRN=<%=MRN%>&page=vbs/lung/pre-tx/preTxOutcome.asp&ID=<%=patientId%>&Referral=<%=rs("ReferralID")%>>Pre-Tx / Tx Committee</a></td></tr>
    <%End If%>
    <tr><td nowrap>Lung Vaccine Due Dates</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=infp&MRN=<%=MRN%>&page=vbs/lung/ID/InfectiousDisease.asp&ID=<%=patientId%>>Infectious Disease</a></td></tr>
    <tr valign=top><td nowrap>Lung Appt Comments</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=appts&page=lung/apptPreTx.aspx&MRN=<%=MRN%>&ID=<%=patientId%>&app=lung>Appointments / Pre-Tx Patient</a>
    <br><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=appts&page=lung/patAppts.aspx&MRN=<%=MRN%>&ID=<%=patientId%>&app=lung>Appointments / Post-Tx Patient</a></td></tr>
    <%If Len(rs("TxDate")) > 0 Then%>
        <tr><td nowrap>Lung Immunosup MD Review</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=immunp&page=immunosup.aspx&MRN=<%=MRN%>&ID=<%=patientId%>&app=lung>Immunosup / MD Review</a></td></tr>
        <tr><td nowrap>Lung Immunosup Medication</td><td nowrap><a target=_blank href=<%=maxUrl%>lung/default.aspx?tab=med&MRN=<%=MRN%>&page=vbs/lung/patient/medication.asp&ID=<%=patientId%>>Medication / Tx</a></td></tr>
    <%End If
End If
rs.Close
Set rs = Nothing%>
</table>
</body>
</html>
<%conn_max.Close
Set conn_max = Nothing%>
