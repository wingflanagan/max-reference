<%
Dim conn_max,rsPat,rsProv,donorABO
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rsPat = conn_max.Execute("SELECT LCadaverUNOSID FROM HeartTransplants WHERE PatientID = " & Request("ID") & " ORDER By TxDate desc")
If Not rsPat.EOF Then DonorABO = rsPat(0)
rsPat.Close
Set rsPat = Nothing
Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
%>
<html><body bgcolor=white style="font:10pt Arial">
<%If Request("btnSubmit") <> "Print Preview" Then%>
  <form action="BlankFaxCoverSheet.asp?ID=<%=Request("ID")%>" method=post>
  <input type=submit name=btnSubmit value="Print Preview">
<%End If%>
<table width=670 style="font:10pt Arial">
<tr><td align=center><img src=../images/UWMedHeart.gif></td></tr>
<tr><td align=center><b>1959 NE Pacific Street, Box 356171</td></tr>
<tr><td align=center><b>Seattle, WA 98195<hr></td></tr>
<tr><td align=center><font size=+1><b>Facsimile Cover Sheet</td></tr>
</table><p/>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial">
<tr><td width=160><b>DATE:</td><td><b><%=DATE%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr valign=top><td><b>TO:</td><td>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea name=prov rows=3 cols=40 style='font:10pt Arial'></textarea>"
Else
	Response.Write Replace(Request("prov"),vbcrlf,"<br>")
End If%>
</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td><b>FAX:</td><td>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<input name=pFax type=text size=15 style='font:10pt Arial'></input>"
Else
	Response.Write Request("pFax")
End If%>
</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td><b>PHONE:</td><td>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<input name=pPhone type=text size=15 style='font:10pt Arial'></input>"
Else
	Response.Write Request("pPhone")
End If%>
</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td><b>FROM:</td><td>UWMC Heart Transplant Program</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td><b>FAX:</td><td>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<select name=fax><option value='206-598-7923'>Pre-Tx: 206-598-7923</option><option value='206-598-7923'>Post-Tx: 206-598-7923</option></select>"
Else
	Response.Write Request("fax")
End If%>
</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td><b>PHONE:</td><td>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<select name=phone>"&_
	"<option value='206-598-8181'>Pre-Tx: 206-598-8181</option>"&_
	"<option value='206-598-2953'>Post-Tx: 206-598-2953</option>"&_
	"<option>Wei Chou RN: 206-598-1447</option>"&_
	"<option>Lexi Dubois RN: 206-598-1717</option>"&_
	"<option>Hannah Kim RN: 206-598-8001</option>"&_
	"<option>Coral Olaveson RN: 206-598-3972</option>"&_
	"<option>Grace Park RN: 206-598-3088</option>"&_
	"</select>"
Else
	Response.Write Request("phone")
End If%>
</td></tr>
<tr><td>&nbsp;</td></tr>
<tr valign=top><td><b>REGARDING:</td><td><b><%=rsPat("LastName")%>,&nbsp;<%=rsPat("FirstName")%>&nbsp;<%=rsPat("MiddleName")%>&nbsp(U<%=Replace(rsPat("HospitalNum"),"-","")%>)&nbsp;&nbsp;&nbsp;&nbsp;DOB: <%=rsPat("DOB")%><br>
<%
'If Len(DonorABO) > 0 Then Response.Write "Donor ABO: " & DonorABO & "<br>"
If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea name=pat rows=3 cols=40 style='font:10pt Arial'></textarea>"
Else
	Response.Write Replace(Request("pat"),vbcrlf,"<br>")
End If%>
</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td><b>PAGES (including cover):</td><td>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<input name=pages type=text size=1 style='font:10pt Arial'></input>"
Else
	Response.Write Request("pages")
End If%>
</td></tr>
<tr><td>&nbsp;</td></tr>
<tr valign=top><td><b>MESSAGE:</td><td>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea name=msg rows=5 cols=60 style='font:10pt Arial'></textarea>"
Else
	Response.Write Replace(Request("msg"),vbcrlf,"<br>")
End If%>
</td></tr>
</table><br>
<img src=/vbs/heart/images/Confidential.jpg>
<table border=1 width=670 cellpadding=0 cellspacing=0 style="font:8pt Arial">
<tr><td>
<b>IMPORTANT WARNING:</b> This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication in error, please notify us immediately by telephone and mail the communication to us at our address printed in the top hand corner of this form or destroy this facsimile.
<br><br>
<b>To the extent that</b> Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information in a safe, secure and confidential manner.  In addition, federal regulations (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose.  State law (RCW 70.24.105) prohibits any further disclosure of this sexually transmitted disease information, including HIV/AIDS,  without specific written consent of the person to whom the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose.
</td></tr>
</table>
</form></body></html>
<%rsPat.Close
Set rsPat = Nothing
conn_max.Close
Set conn_max = Nothing
%>