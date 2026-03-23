<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rsPat,rsProv,rsStudies,pp1,pp2,pp2c,pp3,pp4,cnt
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
Set rsProv = conn_max.Execute("SELECT * FROM Physicians WHERE PhysicianID = " & Request("prov"))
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
%>
<form action="LetterStudiesChecklistCover.asp?ID=<%=Request("ID")%>&fupId=<%=Request("fupId")%>&prov=<%=Request("prov")%>" method=post>
<%'If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><br>"%>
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
<tr valign=top><td width=175><b>FROM:</td><td>Emma Parker<br>Program Coordinator<br>Lung Transplant Service</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>FAX:</td><td>206-598-3425</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>PHONE:</td><td>206-598-5277</td></tr>
<tr><td>&nbsp;</td></tr>
<tr valign=top><td width=175><b>REGARDING:</td><td><b><%=rsPat("LastName")%>, <%=rsPat("FirstName")%>&nbsp;<%=rsPat("MiddleName")%><br>DOB: <%=rsPat("DOB")%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td width=175><b>PAGES (including cover):</td><td>__</td></tr>
</td></tr></table><br>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial">
<tr><td><%=pp4%>&nbsp;<%=rsPat("LastName")%> was recently seen at the University of Washington Pre-Lung Transplant clinic and is ready to start <%=pp3%> evaluation for lung transplantation.
<p/>
Attached is a check-off list of studies <%=pp4%>&nbsp;<%=rsPat("LastName")%> can complete locally through your clinic. <%=pp2c%> has requested that these be scheduled by your office.  I’ve also attached notes and lab results from <%=pp3%> visit at UWMC.
<p/>
Please order and schedule these studies and then fax the reports to us at the fax # noted above when available.
<p/>
We really appreciate your help with this. Please do not hesitate to contact us with any questions.
<p/>
<font size=1>IMPORTANT WARNING: <b>This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication in error, please notify us immediately by telephone and mail the communication to us at our address printed in the top hand corner of this form or destroy this facsimile.
</td></tr></table><br>
<table width=670 border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td><font size=1>To the extent that <b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information in a safe, secure and confidential manner.  In addition, federal regulations (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose.  State law (RCW 70.24.105) prohibits any further disclosure of this sexually transmitted disease information, including HIV/AIDS,  without specific written consent of the person to whom the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose.
</td></tr></table>
</form></body></html>
<%
conn_max.Close
Set conn_max = Nothing
%>