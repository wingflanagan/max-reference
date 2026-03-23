<%Option Explicit%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rs,recipients,sortBy,sqlStr,ofield
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
recipients = Request("recipients")
sortBy = Request("sortBy")
If Len(sortBy) = 0 Then sortBy = "Donor"

If recipients = "All" Then
	sqlStr = "SELECT DISTINCT Donor=dd.LastName+', '+dd.FirstName" & _
    ",DonorMRN='U'+Replace(dd.HospitalNum,'-','')" & _
    ",DonorID=dd.PatientID" & _
    ",Relationship=dl.ReUnrelated" & _
    ",dl.Specify" & _
    ",dw.ReferralDate" & _
    ",dc.DateScreening" & _
    ",DonorStatus=dd.PatientStatus" & _
    ",Recipient=rd.LastName+', '+rd.FirstName" & _
    ",SCHRecipient=dc.ChildRecName" & _
    ",RecipientMRN='U'+Replace(rd.HospitalNum,'-','')" & _
    ",RecipientID=rd.PatientID" & _
    ",RecipientStatus=rd.PatientStatus" & _
    ",re.EmployFName" & _
    " FROM PatientDemographic dd" & _
    ",Workup dw" & _
    ",DonorClinical dc" & _
    " LEFT JOIN LivingDonors dl ON dc.DonorPatientID = dl.DonorPatientID" & _
    " LEFT JOIN PatientDemographic rd ON dl.PatientID = rd.PatientID" & _
    " LEFT JOIN LastKPReferral rl ON rd.PatientID = rl.PatientID" & _
    " LEFT JOIN Workup rw ON rl.PatientID = rw.PatientID AND rl.LastReferred = rw.ReferralDate" & _
    " LEFT JOIN Employees re ON rw.NurseCoordID = re.EmployeeID" & _
    " WHERE dd.PatientType = 'Donor'" & _
    " AND dd.PatientStatus not in ('Deceased','Died','Denied','Not a Donor','Post-donation','Post-donation long term','Withdrew','SCH Inactive','Pending followup response','Donated','')" & _
    " AND dd.PatientID = dw.PatientID" & _
    " AND dw.Organ != 'Liver'" & _
    " AND dw.PatientID = dc.DonorPatientID" & _
    " AND dw.ReferralID = dc.ReferralID" & _
    " ORDER BY " & sortBy
ElseIf recipients = "UWMC" Then
	sqlStr = "SELECT DISTINCT Donor=dd.LastName+', '+dd.FirstName" & _
    ",DonorMRN='U'+Replace(dd.HospitalNum,'-','')" & _
    ",DonorID=dd.PatientID" & _
    ",Relationship=dl.ReUnrelated" & _
    ",dl.Specify" & _
    ",dw.ReferralDate" & _
    ",dc.DateScreening" & _
    ",DonorStatus=dd.PatientStatus" & _
    ",Recipient=rd.LastName+', '+rd.FirstName" & _
    ",RecipientAge=Left(DateDiff(dd,rd.DOB,GetDate())/365.25,2)" & _
    ",RecipientABO=rp.ABO" & _
    ",RecipientMRN='U'+Replace(rd.HospitalNum,'-','')" & _
    ",RecipientID=rd.PatientID" & _
    ",RecipientStatus=rd.PatientStatus" & _
    ",re.EmployFName" & _
    " FROM PatientDemographic dd" & _
    ",Workup dw" & _
    ",DonorClinical dc" & _
    " INNER JOIN LivingDonors dl ON dc.DonorPatientID = dl.DonorPatientID" & _
    " INNER JOIN PatientDemographic rd ON dl.PatientID = rd.PatientID" & _
    " INNER JOIN LastKPReferral rl ON rd.PatientID = rl.PatientID" & _
    " INNER JOIN Workup rw ON rl.PatientID = rw.PatientID AND rl.LastReferred = rw.ReferralDate" & _
    " LEFT JOIN PreTxClinical rp ON rw.ReferralID = rp.ReferralID" & _
    " LEFT JOIN Employees re ON rw.NurseCoordID = re.EmployeeID" & _
    " WHERE dd.PatientType = 'Donor'" & _
    " AND dd.PatientStatus not in ('Deceased','Died','Denied','Not a Donor','Post-donation','Post-donation long term','Withdrew','SCH Inactive','Donated','Pending followup response','')" & _
    " AND dd.PatientID = dw.PatientID" & _
    " AND dw.Organ != 'Liver'" & _
    " AND dw.PatientID = dc.DonorPatientID" & _
    " AND dw.ReferralID = dc.ReferralID" & _
	" AND Len(isnull(dc.ChildRecName,'')) = 0" & _
    " ORDER BY " & sortBy
ElseIf recipients = "SCH" Then
	sqlStr = "SELECT DISTINCT Donor=dd.LastName+', '+dd.FirstName" & _
    ",DonorMRN='U'+Replace(dd.HospitalNum,'-','')" & _
    ",DonorID=dd.PatientID" & _
    ",Relationship=dl.ReUnrelated" & _
    ",dl.Specify" & _
    ",dw.ReferralDate" & _
    ",dw.ReferralReason" & _
    ",dc.DateScreening" & _
    ",DonorStatus=dd.PatientStatus" & _
    ",Recipient=dc.ChildRecName" & _
    ",wd.InitialLetterDate" & _
    ",wd.InfoSentDate" & _
    ",wd.ReviewLetterDate" & _
    " FROM PatientDemographic dd" & _
    ",Workup dw" & _
    ",WorkupDonor wd" & _
    ",DonorClinical dc" & _
    " INNER JOIN LivingDonors dl ON dc.DonorPatientID = dl.DonorPatientID" & _
    " INNER JOIN PatientDemographic rd ON dl.PatientID = rd.PatientID" & _
    " WHERE dd.PatientType = 'Donor'" & _
    " AND dd.PatientStatus not in ('Deceased','Died','Denied','Not a Donor','Post-donation','Post-donation long term','Withdrew','SCH Inactive','Pending followup response','Donated','')" & _
    " AND dd.PatientID = dw.PatientID" & _
    " AND dw.Organ != 'Liver'" & _
    " AND dw.PatientID = dc.DonorPatientID" & _
    " AND dw.ReferralID = wd.ReferralID" & _
    " AND wd.ReferralID = dc.ReferralID" & _
	" AND Len(isnull(dc.ChildRecName,'')) > 0" & _
    " ORDER BY " & sortBy
ElseIf recipients = "None" Then
	sqlStr = "SELECT DISTINCT Donor=dd.LastName+', '+dd.FirstName" & _
    ",DonorMRN='U'+Replace(dd.HospitalNum,'-','')" & _
    ",DonorID=dd.PatientID" & _
    ",dw.ReferralDate" & _
    ",dc.DateScreening" & _
    ",DonorStatus=dd.PatientStatus" & _
    " FROM PatientDemographic dd" & _
    ",Workup dw" & _
    ",DonorClinical dc" & _
    " WHERE dd.PatientType = 'Donor'" & _
    " AND dd.PatientStatus not in ('Deceased','Died','Denied','Not a Donor','Post-donation','Post-donation long term','Withdrew','SCH Inactive','Donated','Pending followup response','')" & _
    " AND dd.PatientID = dw.PatientID" & _
    " AND dw.Organ != 'Liver'" & _
    " AND dw.PatientID = dc.DonorPatientID" & _
    " AND dw.ReferralID = dc.ReferralID" & _
    " AND NOT EXISTS (SELECT * FROM LivingDonors dl WHERE dc.DonorPatientID = dl.DonorPatientID)" & _
    " ORDER BY " & sortBy
End If
Set rs = Server.CreateObject("ADODB.Recordset")
rs.Open sqlStr,conn_max,1,3
%>
<center>
<b>UWMC Transplant Program<br>
Kidney Donors Pre-Donation as of <%=Date%><br>
Recipients: <%=recipients%>
</b><p/>
<table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial"><tr>
<%For Each ofield in rs.Fields
	If ofield.name <> "DonorID" And ofield.name <> "RecipientID" Then%>
		<th><a href="../reports/listKDonors.asp?recipients=<%=recipients%>&sortBy=<%=ofield.name%>"><%=ofield.name%></a></th>
	<%End If
Next
Response.Write "</tr>"
Do While Not rs.EOF
	Response.Write "<tr>"
	For Each ofield in rs.Fields
		If ofield.name <> "DonorID" And ofield.name <> "RecipientID" Then
			If ofield.name = "Donor" Then
				Response.Write "<td><a target=_blank href=" & Session("max2Url") & "default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=" & rs("DonorID") & "&MRN=" & rs("DonorMRN") & "&Donor=1>" & ofield.value & "</a></td>"
			ElseIf ofield.name = "Recipient" And ofield.value <> "Children's, Recipient" And recipients <> "SCH" Then
				Response.Write "<td><a target=_blank href=" & Session("max2Url") & "default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=" & rs("RecipientID") & "&MRN=" & rs("RecipientMRN") & ">" & ofield.value & "</a></td>"
			Else
				Response.Write "<td>" & ofield.value & "&nbsp;</td>"
			End If
		End If
	Next
	rs.MoveNext
	Response.Write "</tr>"
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing%>
</table>
</center>
</body>
</html>