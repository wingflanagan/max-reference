<%Option Explicit%>
<html>
<head><title>MAX Prednisone Taper</title></head>
<body bgcolor=white style="font:11pt Arial">
<%
Dim conn_max,startDt,rs,ibw,wt,order
startDt = Request("StartDate")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

If Len(Request("button")) > 0 Then
  conn_max.Execute("UPDATE LungPredTaper SET" & _
  " Order1 = " & sqlVal(Request("Order1")) & _
  ",Order2 = " & sqlVal(Request("Order2")) & _
  ",Order3 = " & sqlVal(Request("Order3")) & _
  ",Order4 = " & sqlVal(Request("Order4")) & _
  ",Order5 = " & sqlVal(Request("Order5")) & _
  ",Order6 = " & sqlVal(Request("Order6")) & _
  ",Order7 = " & sqlVal(Request("Order7")) & _
  " WHERE PatientID = " & Request("ID") & _
  " AND StartDate = '"&startDt&"'")
  If Request("button") = "Patient View" Then%>
    <script language=javascript>window.open("PredTaperPat.asp?ID=<%=Request("ID")%>&StartDate=<%=startDt%>")</script>
  <%End If
End If

Set rs = conn_max.Execute("SELECT a.*,b.*" & _
" FROM PatientDemographic a,LungPredTaper b" & _
" WHERE a.PatientID = " & Request("ID") & _
" AND a.PatientID = b.PatientID" & _
" AND b.StartDate = '"&startDt&"'")

ibw = CDbl(24*rs("TxHeight")*rs("TxHeight")/10000)
If rs("TxWeight") < ibw Then
	wt = rs("TxWeight")
Else
	wt = ibw
End If
%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%> <%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<td><b>Weight: <%=rs("TxWeight")%> kg</td>
<td><b>IBW: <%=Round(ibw,1)%> kg</td>
<td align=right><input type=button value=Print onclick='window.print();'></input></td></tr>
<tr><td colspan=4><hr noshade size=1></td></tr></table>
<form action="PredTaper.asp?ID=<%=Request("ID")%>&StartDate=<%=startDt%>" method=post>
<b>Prednisone Taper Schedule</b><br><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr bgcolor=lightyellow valign=bottom><td></td><td align=center><b>Dose<br>Calculation</td><td align=center><b>Daily Dose<br>Ordered</td><td align=center><b>Weaning Dates</td></tr>
<%
If Len(rs("Order1")) > 0 Then
	order = rs("Order1")
Else
	order = Round(.7*wt/5)*5
End If
If order > 5 Then%>
	<tr><td>0.7 mg/kg per Day x 14 Days</td><td align=center><%=Round(.7*wt,1)%> mg</td><td align=center><input type=text name=Order1 value="<%=order%>"
	size=2 style="font:10pt Arial">mg</td><td align=center><%=startDt%></td></tr>
<%End If
order = ""
If Len(rs("Order2")) > 0 Then
	order = rs("Order2")
Else
	order = Round(.6*wt/5)*5
End If
If order > 5 Then%>
	<tr><td>0.6 mg/kg per Day x 14 Days</td><td align=center><%=Round(.6*wt,1)%> mg</td><td align=center><input type=text name=Order2 value="<%=order%>"
	size=2 style="font:10pt Arial">mg</td><td align=center><%=DateAdd("d",14,startDt)%></td></tr>
<%End If
order = ""
If Len(rs("Order3")) > 0 Then
	order = rs("Order3")
Else
	order = Round(.5*wt/5)*5
End If
If order > 5 Then%>
	<tr><td>0.5 mg/kg per Day x 14 Days</td><td align=center><%=Round(.5*wt,1)%> mg</td><td align=center><input type=text name=Order3 value="<%=order%>"
	size=2 style="font:10pt Arial">mg</td><td align=center><%=DateAdd("d",28,startDt)%></td></tr>
<%End If
order = ""
If Len(rs("Order4")) > 0 Then
	order = rs("Order4")
Else
	order = Round(.4*wt/5)*5
End If
If order > 5 Then%>
	<tr><td>0.4 mg/kg per Day x 14 Days</td><td align=center><%=Round(.4*wt,1)%> mg</td><td align=center><input type=text name=Order4 value="<%=order%>"
	size=2 style="font:10pt Arial">mg</td><td align=center><%=DateAdd("d",42,startDt)%></td></tr>
<%End If
order = ""
If Len(rs("Order5")) > 0 Then
	order = rs("Order5")
Else
	order = Round(.3*wt/5)*5
End If
If order > 5 Then%>
	<tr><td>0.3 mg/kg per Day x 14 Days</td><td align=center><%=Round(.3*wt,1)%> mg</td><td align=center><input type=text name=Order5 value="<%=order%>"
	size=2 style="font:10pt Arial">mg</td><td align=center><%=DateAdd("d",56,startDt)%></td></tr>
<%End If
order = ""
If Len(rs("Order6")) > 0 Then
	order = rs("Order6")
Else
	order = Round(.2*wt/5)*5
End If
If order > 5 Then%>
	<tr><td>0.2 mg/kg per Day x 14 Days</td><td align=center><%=Round(.2*wt,1)%> mg</td><td align=center><input type=text name=Order6 value="<%=order%>"
	size=2 style="font:10pt Arial">mg</td><td align=center><%=DateAdd("d",70,startDt)%></td></tr>
<%End If
order = ""
If Len(rs("Order7")) > 0 Then
	order = rs("Order7")
Else
	order = Round(.15*wt/5)*5
End If
If order > 5 Then%>
	<tr><td>0.15 mg/kg per Day x 14 Days</td><td align=center><%=Round(.15*wt,1)%> mg</td><td align=center><input type=text name=Order7 value="<%=order%>"
	size=2 style="font:10pt Arial">mg</td><td align=center><%=DateAdd("d",84,startDt)%></td></tr>
<%End If%>
</table><br>
<input type=submit name=button value="Save">&nbsp;&nbsp;<input type=submit name=button value="Patient View">
</form>
<%
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing

Function sqlVal(val)
	If Len(val) = 0 Then
		sqlval = "null"
	Else
		sqlVal = val
	End If
End Function
%>
</body>
</html>