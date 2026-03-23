<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rsPat,rsFup,rsLocal,rsUW,ttl,cnt,study
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
Set rsFup = conn_max.Execute("SELECT * FROM LungPreTxFup" &_
" WHERE PatientID = " & Request("ID") &_
" AND ReferralID = " & Request("Referral") &_
" AND FupID = " & Request("fupId"))
Set rsLocal = conn_max.Execute("SELECT s.*,p.LName,p.FName" & _
" FROM LungAdditionalStudies s INNER JOIN LungPreTxAppt a ON a.FupID = " & Request("fupId") & " AND ApptType = 'Local Studies' AND s.StudyID = a.StudyID" & _
" INNER JOIN Physicians p ON s.LocalProvID = p.PhysicianID" & _
" WHERE s.ReferralID = " & Request("Referral") & _
" AND s.LocationLocal = 1" & _
" ORDER BY Replace(s.Study,'Other','zzOther')")
Set rsUW = conn_max.Execute("SELECT s.*" & _
" FROM LungAdditionalStudies s INNER JOIN LungPreTxAppt a ON a.FupID = " & Request("fupId") & " AND ApptType = 'UW Studies' AND s.StudyID = a.StudyID" & _
" WHERE s.ReferralID = " & Request("Referral") & _
" AND s.StudyNeeded = 1" & _
" ORDER BY Replace(s.Study,'Other','zzOther')")
If rsPat("Gender") = "F" Then
	ttl = "Ms."
Else
	ttl = "Mr."
End If
Response.Write "<form action=LetterPreTxFup.asp?ID="&Request("ID")&"&Referral="&Request("Referral")&"&fupId="&Request("fupId")&" method=post>"%>
<input type=hidden name=appt value="<%=Request("appt")%>">
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><p/>"%>
<table style='font:10pt Arial' cellpadding=1 cellspacing=0>
<tr valign=top><td width='60%'><%=FormatDateTime(Date,1)%></td><td width='40%'><img src="UWMedicine.gif"></td></tr>
<tr valign=top><td><b>RE: Studies/Labs</td><td><b>University of Washington Medical Center</b>
<br>Pre Lung Transplant Program
<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195
<br>Phone: 206-598-5277<br>Fax: 206-598-3425</td></tr></table>
<br><%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%>
<br><%=rsPat("Address")%>&nbsp;<%=rsPat("Address2")%>
<br><%=rsPat("City")%>, <%=rsPat("State")%>&nbsp;<%=rsPat("Zip")%>&nbsp;<%=rsPat("Zipext")%>
<p/>Dear <%=ttl%> <%=rsPat("LastName")%>,
<p/>Thank you for attending your recent appointment(s) with the UW Medicine Pre Lung Transplant team. We are writing to provide you a summary of studies/labs that will be due before your next University of Washington Medical Center (UWMC) Pre Transplant Clinic appointment.
<p/>Prior to your next visit with us, the following studies/labs are due and will be requested through the provider's office listed below:
<p/>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea style='font:10pt Arial' rows=5 cols=110 name=local>"
	Do While Not rsLocal.EOF
		If rsLocal("Study") = "Other" Then
			study = rsLocal("Other")
		Else
			study = rsLocal("Study")
		End If
		cnt = cnt + 1
		If cnt > 1 Then Response.Write vbcrlf
		Response.Write cnt & ". " & study & " with Dr. " & rsLocal("FName") & " " & rsLocal("LName")
		rsLocal.MoveNext
	Loop
	Response.Write "</textarea>"
Else
	Response.Write Replace(Request("local"),vbcrlf,"<br>")
End If%>
<p/>Please follow up with these providers regarding this and notify the UW Medicine Pre Lung Transplant team when they are scheduled and/or completed. This allows us to obtain results and reports for review.
<p/>Prior to your next Pre Lung Transplant Clinic visit, the following studies/labs will be scheduled at UWMC:
<p/>
<%cnt = 0
If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea style='font:10pt Arial' rows=5 cols=110 name=uw>"
	Do While Not rsUW.EOF
		If rsUW("Study") = "Other" Then
			study = rsUW("Other")
		Else
			study = rsUW("Study")
		End If
		cnt = cnt + 1
		If cnt > 1 Then Response.Write vbcrlf
		Response.Write cnt & ". " & study
		rsUW.MoveNext
	Loop
	Response.Write "</textarea>"
Else
	Response.Write Replace(Request("uw"),vbcrlf,"<br>")
End If%>
<p/>We are planning to see you back in the UW Medicine Pre Lung Transplant Clinic on <%=rsFup("DueDate")%>.  You will hear from our Program Coordinator, Emma Parker, regarding scheduling approximately the month prior.
<p/>Please notify the UW Medicine Pre Lung Transplant team at <b>206-598-5277</b> if you have any changes with your health even if unrelated to your lung disease, hospitalizations or emergency room visits, or changes to your Lung Transplant Caregiver plan or Insurance coverage. In addition, feel free to contact us if you have any questions.
<p/>Sincerely,
<p/>Lung Transplant Team
</form></body></html>
<%
rsPat.Close
Set rsPat = Nothing
rsFup.Close
Set rsFup = Nothing
rsLocal.Close
Set rsLocal = Nothing
rsUW.Close
Set rsUW = Nothing
conn_max.Close
Set conn_max = Nothing
%>