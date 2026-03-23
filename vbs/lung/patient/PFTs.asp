<%Option Explicit%>
<html>
<head><title>Lung Post-Tx PFTs</title></head>
<body bgcolor=white style="font:10pt Arial">
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<%
Dim conn_max,rs,Job,cnt,ttl

Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT Job FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If Not rs.EOF Then Job = rs(0)
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<td><b><%=rs("PatientType")%></td>
<td><b>DOB <%=rs("DOB")%></td>
<td align=right>
<input type=button value=Print onclick='window.print();'></input>
</td></tr>
<tr><td colspan=4><hr></td></tr>
<tr><td colspan=4 align=center><table border=0 cellpadding=0 cellspacing=0 style="font:10pt Arial">
<tr valign=baseline><td><b>Lung Post-Tx Pulmonary Function Tests</td>
<%If Job = "Nurse" Then%>
	<td width=100 align=right><form action=PFTsUpd.asp?ID=<%=Request("ID")%> method=post><input type=submit name=btnSubmit value="Add PFT"></form></td>
<%End If%>
</tr><tr><td><table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial">
<tr bgcolor=lightyellow><td align=center><b>Best FVC</td>
<td align=center><b>Best FEV1</td>
<td align=center><b>Best FEF25-75%</td>
</tr><tr><td align=center valign=top>
<%Set rs = conn_max.Execute("SELECT TOP 3 FVC=Cast(FVC as float) FROM LungPostTxPFTs WHERE PatientID = " & Request ("ID") & " AND IsNumeric(FVC) = 1 ORDER BY FVC desc")
Do While Not rs.EOF
    If cnt > 0 Then Response.Write "<br>"
	Response.Write rs(0)
	ttl = ttl + rs(0)
	cnt = cnt + 1
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
If cnt > 0 Then Response.Write "<br>Avg: "&Round(ttl/cnt,2)%>
</td><td align=center valign=top>
<%cnt = 0
ttl = 0
Set rs = conn_max.Execute("SELECT TOP 3 FEV1=Cast(FEV1 as float) FROM LungPostTxPFTs WHERE PatientID = " & Request ("ID") & " AND IsNumeric(FEV1) = 1 ORDER BY FEV1 desc")
Do While Not rs.EOF
    If cnt > 0 Then Response.Write "<br>"
	Response.Write rs(0)
	ttl = ttl + rs(0)
	cnt = cnt + 1
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
If cnt > 0 Then Response.Write "<br>Avg: "&Round(ttl/cnt,2)%>
</td><td align=center valign=top>
<%cnt = 0
ttl = 0
Set rs = conn_max.Execute("SELECT TOP 3 FEF=Cast(FEF as float) FROM LungPostTxPFTs WHERE PatientID = " & Request ("ID") & " AND IsNumeric(FEF) = 1 ORDER BY FEF desc")
Do While Not rs.EOF
    If cnt > 0 Then Response.Write "<br>"
	Response.Write rs(0)
	ttl = ttl + rs(0)
	cnt = cnt + 1
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
If cnt > 0 Then Response.Write "<br>Avg: "&Round(ttl/cnt,2)%>
</td></tr></table></td></tr></table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial">
<tr bgcolor=lightyellow><td align=center><b>Date</td>
<td align=center><b>Location</td>
<td align=center><b>FEV1/FVC</td>
<td align=center colspan=2><b>FVC</td>
<td align=center colspan=2><b>FEV1</td>
<td align=center colspan=2><b>FEF25-75%</td>
<td align=center colspan=2><b>TLC</td>
<td align=center colspan=2><b>RV</td>
<td align=center colspan=2><b>DLCO</td>
</tr>
<%Set rs = conn_max.Execute("Select * from LungPostTxPFTs Where PatientID = " & Request ("ID") & " order by TestDate desc")
Do While Not rs.EOF%>
	<tr><td align=center>
	<%If Job = "Nurse" Then Response.Write "<a href=PFTsUpd.asp?ID="&Request("ID")&"&TestID="&rs("TestID")&"><font color=purple>"%>
	<%=rs("TestDate")%></a></td>
	<td width=60 align=center><%=rs("Loc")%>&nbsp;</td>
	<td width=60 align=center><%=rs("FEV1FVC")%>&nbsp;</td>
	<td width=35 align=center><%=rs("FVC")%>&nbsp;</td>
	<td width=35 align=center><%=displayPct(rs("FVCPercent"))%></td>
	<td width=35 align=center><%=rs("FEV1")%>&nbsp;</td>
	<td width=35 align=center><%=displayPct(rs("FEV1Percent"))%></td>
	<td width=35 align=center><%=rs("FEF")%>&nbsp;</td>
	<td width=35 align=center><%=displayPct(rs("FEFPercent"))%></td>
	<td width=35 align=center><%=rs("TLC")%>&nbsp;</td>
	<td width=35 align=center><%=displayPct(rs("TLCPercent"))%></td>
	<td width=35 align=center><%=rs("RV")%>&nbsp;</td>
	<td width=35 align=center><%=displayPct(rs("RVPercent"))%></td>
	<td width=35 align=center><%=rs("DLCO")%>&nbsp;</td>
	<td width=35 align=center><%=displayPct(rs("DLCOPercent"))%></td>
	</tr>
	<%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing

Function displayPct(pct)
	If Len(pct) > 0 Then
		displayPct = pct & "%"
	Else
		displayPct = "&nbsp;"
	End If
End Function
%>
</table>
</form>
</body>
</html>