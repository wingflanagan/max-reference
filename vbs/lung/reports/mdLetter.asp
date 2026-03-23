<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rs,ttl
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT d.*,t.TxDate" & _
" FROM PatientDemographic d LEFT JOIN LungTransplants t ON d.PatientID = t.PatientID" & _
" WHERE d.PatientID = " & Request("ID") & _
" ORDER BY t.TxDate desc")
If rs("Gender") = "F" Then
	ttl = "Ms. "
Else
	ttl = "Mr. "
End If
%>
<form action="mdLetter.asp?ID=<%=Request("ID")%>" method=post>
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><p/>"%>
<table style='font:10pt Arial' cellpadding=1 cellspacing=0 width=670>
<tr valign=top><td width='60%'><%=FormatDateTime(Date,1)%></td><td width='40%'><img src="UWMedicine.gif"></td></tr>
<tr><td></td><td><b>University of Washington Medical Center</b>
<br>Lung Transplant Program
<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195</td></tr></table>
<br><b>RE: <%=rs("FirstName")%>&nbsp;<%=rs("LastName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%>&nbsp;&nbsp;DOB <%=rs("DOB")%>
<%If Len(rs("TxDate")) > 0 Then Response.Write "&nbsp;&nbsp;Transplant " & rs("TxDate")%>
</b><br>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea style='font:10pt Arial' rows=4 cols=45 name=addr>To:</textarea><br>" & _
	"<textarea style='font:10pt Arial' rows=10 cols=100 name=body>To Whom it May Concern:" & vbcrlf & vbcrlf
    If Request("type") = "Cancel" Then
	    Response.Write "We have advised that " & ttl & rs("LastName") & " cancel their flight/trip that was scheduled for ________ for dates ________ due to the risk posed to them by COVID-19.  " & ttl & rs("LastName") & " is a lung transplant recipient and has a suppressed immune system.  Therefore, it is medically unsafe for them to travel at this time.</textarea>"
	Else
	    Response.Write "We have advised that " & ttl & rs("LastName") & " be excused from their current employment due to the risk posed to them by COVID-19.  " & ttl & rs("LastName") & " is a lung transplant recipient and has a suppressed immune system.  Therefore, it is medically unsafe for them to work at this time.</textarea>"
    End If
Else
	Response.Write "<br>"&Replace(Request("addr"),vbcrlf,"<br>")&"<br><br>"& Replace(Request("body"),vbcrlf,"<br>")
End If%>
</table><p/>
If you need any additional information, please contact us at 206-598-5668 or Fax 206-598-3856.
<br><br>Sincerely,
<br><img src="../images/Lease Signature.jpg">
<br>Erika D. Lease, MD
<br>Medical Director
<br>UW Medicine Lung Transplant Program
</form></body></html>
<%
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>