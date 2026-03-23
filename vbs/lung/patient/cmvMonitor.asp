<%Option Explicit%>
<html>
<%If Len(Request("button")) = 0 Then%>
	<head><title>CMV Monitoring</title></head>
<%End If%>
<body bgcolor=white style="font:10pt Arial">
<%
Dim edit,txDt,cmvDt,conn_max,rs
If Len(Request("button")) = 0 Then edit = True
txDt = CDate(Request("txDt"))
cmvDt = CDate(Request("cmvDt"))
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
%>
<form action="cmvMonitor.asp?ID=<%=Request("ID")%>&StartDate=<%=cmvDt%>" method=post>
<input type=hidden name=txDt value="<%=txDt%>">
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial"><tr><td>
<b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%>&nbsp;&nbsp;Transplant: <%=txDt%></b>
<p>CYTOMEGALOVIRUS (CMV)</p>
<p>CMV is one of the most important viruses occurring in immunosuppressed patients. The risk of CMV infection depends on the status of the donor (D) and recipient (R). Lung transplant recipients previously infected with CMV (R+) can receive an organ from a donor who had also been previously infected with CMV (D+) or from a donor who had NOT been previously infected (D-). Similarly, a lung transplant recipient NOT previously infected with CMV (R-) can receive an organ from a donor who had been previously infected with CMV (D+) or from a donor who had also not been previously infected (D-). While CMV infection can occur in any transplant patient, lung transplant recipients without a previous CMV infection (R-) but who received an organ from a donor WITH a previous CMV infection (D+) are at highest risk of reactivation as they have not previously developed immunity to CMV. The immunosuppressive medications often prevent these patients from developing immunity to CMV, which makes it difficult for their immune system to keep the CMV under control.</p>
<p>Lung transplant recipients receive antiviral prophylaxis (valganciclovir) to prevent CMV reactivation if either they or their donor has a history of a previous CMV infection. The duration of prophylaxis depends on the individual CMV status of the donor and recipient and whether any episodes of CMV infection have occurred after transplant.</p>
<p>A CMV blood test is checked frequently throughout the first year after a lung transplant and with every clinic visit with the UW Lung Transplant team. Many times CMV is found in the blood before the patient has any symptoms. If present, symptoms can include fever, severe fatigue (new onset), shortness of breath, abdominal pain, nausea/vomiting, or diarrhea. If CMV is found, treatment is started and continued until the CMV is gone, ranging from 3 weeks to several months.</p>
<p>Once your prophylactic course of Valganciclovir is complete, please adhere to the following schedule for CMV blood tests during the first year after transplant. We will always notify you if there are changes to the monitoring schedule listed below.</p>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td nowrap>CMV MONITORING</td><td nowrap>START DATE</td><td nowrap>STOP DATE</td><td>COMMENTS</td></tr>
<tr valign=top><td>Weekly</td><td>
<%If edit Then
	Response.Write "<input type=text size=9 name=wBegDt value='" & cmvDt & "'>"
Else
	Response.Write Request("wBegDt")
End If%>
</td><td>
<%If edit Then
	Response.Write "<input type=text size=9 name=wEndDt value='" & DateAdd("m",1,cmvDt) & "'>"
Else
	Response.Write Request("wEndDt")
End If%>
</td><td>
<%If edit Then
	Response.Write "<textarea style='font:10pt Arial' rows=3 cols=55 name=wCom></textarea>"
Else
	Response.Write Replace(Request("wCom"),vbcrlf,"<br>")
End If%>
</td></tr>
<tr valign=top><td>Every 2 weeks</td><td>
<%If edit Then
	Response.Write "<input type=text size=9 name=bwBegDt value='" & DateAdd("m",1,cmvDt) & "'>"
Else
	Response.Write Request("bwBegDt")
End If%>
</td><td>
<%If edit Then
	Response.Write "<input type=text size=9 name=bwEndDt value='" & DateAdd("m",3,cmvDt) & "'>"
Else
	Response.Write Request("bwEndDt")
End If%>
</td><td>
<%If edit Then
	Response.Write "<textarea style='font:10pt Arial' rows=3 cols=55 name=bwCom></textarea>"
Else
	Response.Write Replace(Request("bwCom"),vbcrlf,"<br>")
End If%>
</td></tr>
<tr valign=top><td>Monthly</td><td>
<%If edit Then
	Response.Write "<input type=text size=9 name=mBegDt value='" & DateAdd("m",3,cmvDt) & "'>"
Else
	Response.Write Request("mBegDt")
End If%>
</td><td>
<%If edit Then
	Response.Write "<input type=text size=9 name=mEndDt value='" & DateAdd("m",12,txDt) & "'>"
Else
	Response.Write Request("mEndDt")
End If%>
</td><td>
<%If edit Then
	Response.Write "<textarea style='font:10pt Arial' rows=3 cols=55 name=mCom></textarea>"
Else
	Response.Write Replace(Request("mCom"),vbcrlf,"<br>")
End If%>
</td></tr>
</table>
<%If edit Then
	Response.Write "<p><input type=submit name=button value='Print Preview'></p>"
End If%>
</td></tr></table>
</form>
<%
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</body>
</html>