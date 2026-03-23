<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rsPat,rsProv,rsStudies,study,status,pp1,pp2,pp2c,pp3,pp4,cnt
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
Set rsProv = conn_max.Execute("SELECT * FROM Physicians WHERE PhysicianID = " & Request("prov"))
If Len(Request("fupId")) > 0 Then
	Set rsStudies = conn_max.Execute("SELECT s.Study,s.Other" & _
	" FROM LungPreTxAppt a,LungAdditionalStudies s" & _
	" WHERE a.FupID = " & Request("fupId") & _
	" AND a.ApptType = 'Local Studies'" & _
	" AND a.StudyID = s.StudyID" & _
	" AND s.LocalProvID = " & Request("prov") & _
	" ORDER BY s.Study")
Else
	Set rsStudies = conn_max.Execute("SELECT s.Study,s.Other" & _
	" FROM WorkupLung w,LungAdditionalStudies s" & _
	" WHERE w.PatientID = " & Request("ID") & _
	" AND w.ReferralID = (SELECT MAX(w1.ReferralID) FROM WorkupLung w1 WHERE w.PatientID = w1.PatientID AND w1.Status != 'Inactive')" & _
	" AND w.ReferralID = s.ReferralID" & _
	" AND s.LocationLocal = 1" & _
	" AND s.LocalProvID = " & Request("prov") & _
	" ORDER BY s.Study")
End If
If rsPat("Gender") = "F" Then
	pp1 = "her"
	pp2 = "she"
	pp2c = "She"
	pp3 = "her"
	pp4 = "Ms."
Else
	pp1 = "him"
	pp2 = "he"
	pp2c = "He"
	pp3 = "his"
	pp4 = "Mr."
End If
If rsPat("LungPatientStatus") = "Active - Lung List" Or rsPat("LungPatientStatus") = "Active - HL List" Or rsPat("LungPatientStatus") = "Status 7" Then
	status = "listed"
ElseIf rsPat("LungPatientStatus") = "New Referral" Or rsPat("LungPatientStatus") = "Workup in Progress" Then
	status = "being evaluated"
Else
	status = "<font color=red>not listed nor being evaluated</font>"
End If
%>
<form action="LetterStudiesCover.asp?ID=<%=Request("ID")%>&fupId=<%=Request("fupId")%>&prov=<%=Request("prov")%>" method=post>
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><br>"%>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial">
<tr><td align=right><img src=/vbs/images/uwmed-logo.gif><td></tr>
<tr><td>Pre-Lung Transplant Program<br>1959 NE Pacific Street, Box 356175<br>Seattle, WA 98195<hr></td></tr>
<tr><td align=center><h1>Facsimile Cover Sheet</td></tr>
<tr><td>&nbsp;</td></tr>
</table>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial">
<tr><td width=175><b>DATE:</td><td><%=FormatDateTime(Date,1)%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>TO:</td><td>Dr. <%=rsProv("FName")%>&nbsp;<%=rsProv("LName")%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>FAX:</td><td><b><%=rsProv("Fax")%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>PHONE:</td><td><%=rsProv("Phone")%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr valign=top><td width=175><b>FROM:</td><td>UW Medicine Pre Lung Program Coordinator</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>FAX:</td><td>206-598-3425</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>PHONE:</td><td>206-598-5277</td></tr>
<tr><td>&nbsp;</td></tr>
<tr valign=top><td width=175><b>REGARDING:</td><td><b><%=rsPat("LastName")%>, <%=rsPat("FirstName")%>&nbsp;<%=rsPat("MiddleName")%><br>DOB: <%=rsPat("DOB")%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>PAGES (including cover):</td><td>1</td></tr>
</td></tr></table><br>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial">
<tr><td><%=pp4%>&nbsp;<%=rsPat("LastName")%> was recently seen at the University of Washington Pre-Lung Transplant clinic and is currently <%=status%> for lung transplantation.
<p/>
To keep <%=pp1%> up to date on studies as recommended by the UW Medicine Pre Transplant physicians, <%=pp2%> is due to update the following:
<p/>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea style='font:10pt Arial' rows=5 cols=110 name=studies>"
	Do While Not rsStudies.EOF
		If rsStudies("Study") = "Other" Then
			study = rsStudies("Other")
		Else
			study = rsStudies("Study")
		End If
		cnt = cnt + 1
		If cnt > 1 Then Response.Write vbcrlf
		Response.Write cnt & ". " & study
		rsStudies.MoveNext
	Loop
	Response.Write "</textarea>"
Else
	Response.Write Replace(Request("studies"),vbcrlf,"<br>")
End If%>
<p/>
<%=pp2c%> has requested that this be arranged by your office.
<p/>
Please order and schedule the studies above and fax the reports to us when available. We really appreciate your help with this. Please do not hesitate to contact us with any questions.
<p/>
Thank you
<p/>
<font size=1>IMPORTANT WARNING: <b>This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication in error, please notify us immediately by telephone and mail the communication to us at our address printed in the top hand corner of this form or destroy this facsimile.
</td></tr></table><br>
<table width=670 border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td><font size=1>To the extent that <b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information in a safe, secure and confidential manner.  In addition, federal regulations (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose.  State law (RCW 70.24.105) prohibits any further disclosure of this sexually transmitted disease information, including HIV/AIDS,  without specific written consent of the person to whom the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose.
</td></tr></table>
</form></body></html>
<%
rsPat.Close
Set rsPat = Nothing
rsProv.Close
Set rsProv = Nothing
rsStudies.Close
Set rsStudies = Nothing
conn_max.Close
Set conn_max = Nothing
%>