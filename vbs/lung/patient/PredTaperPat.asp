<%Option Explicit%>
<html>
<body bgcolor=white style="font:11pt Arial">
<%
Dim conn_max,startDt,rs,ibw,wt
startDt = Request("StartDate")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT a.*,b.*" & _
" FROM PatientDemographic a,LungPredTaper b" & _
" WHERE a.PatientID = " & Request("ID") & _
" AND a.PatientID = b.PatientID" & _
" AND b.StartDate = '" & startDt & "'")
%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%> <%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<tr><td><hr noshade size=1></td></tr></table>
<form action="PredTaper.asp?ID=<%=Request("ID")%>&StartDate=<%=startDt%>" method=post>
<b>Prednisone Taper Schedule</b><br><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr bgcolor=lightyellow valign=bottom><td></td><td align=center><b>Daily Dose<br>Ordered</td><td align=center><b>Weaning Dates</td></tr>
<%If Len(rs("Order1")) > 0 Then%>
	<tr><td>0.7 mg/kg per Day x 14 Days</td><td align=center><%=rs("Order1")%> mg</td><td align=center><%=startDt%></td></tr>
<%End If
If Len(rs("Order2")) > 0 Then%>
	<tr><td>0.6 mg/kg per Day x 14 Days</td><td align=center><%=rs("Order2")%> mg</td><td align=center><%=DateAdd("d",14,startDt)%></td></tr>
<%End If
If Len(rs("Order3")) > 0 Then%>
	<tr><td>0.5 mg/kg per Day x 14 Days</td><td align=center><%=rs("Order3")%> mg</td><td align=center><%=DateAdd("d",28,startDt)%></td></tr>
<%End If
If Len(rs("Order4")) > 0 Then%>
	<tr><td>0.4 mg/kg per Day x 14 Days</td><td align=center><%=rs("Order4")%> mg</td><td align=center><%=DateAdd("d",42,startDt)%></td></tr>
<%End If
If Len(rs("Order5")) > 0 Then%>
	<tr><td>0.3 mg/kg per Day x 14 Days</td><td align=center><%=rs("Order5")%> mg</td><td align=center><%=DateAdd("d",56,startDt)%></td></tr>
<%End If
If Len(rs("Order6")) > 0 Then%>
	<tr><td>0.2 mg/kg per Day x 14 Days</td><td align=center><%=rs("Order6")%> mg</td><td align=center><%=DateAdd("d",70,startDt)%></td></tr>
<%End If
If Len(rs("Order7")) > 0 Then%>
	<tr><td>0.15 mg/kg per Day x 14 Days</td><td align=center><%=rs("Order7")%> mg</td><td align=center><%=DateAdd("d",84,startDt)%></td></tr>
<%End If%>
</table>
<%
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</body>
</html>