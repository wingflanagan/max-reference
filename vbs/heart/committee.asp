<%Option Explicit%>
<html>
<head><title>Tx Committee</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs,job,sql,decision
Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT Job FROM HeartEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If Not rs.EOF Then job = rs(0)
rs.Close
Set rs = Nothing

sql = "SELECT c.*,w.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),PatName=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),d.HeartPatientStatus" & _
" FROM max_adm.HeartCommitteeConf c,WorkupHeart w,PatientDemographic d" & _
" WHERE c.Committee = '" & Request("Committee") & "'" & _
" AND c.ReferralID = w.ReferralID" & _
" AND w.PatientID = d.PatientID" & _
" ORDER BY PatName"

If Request("btnSubmit") = "Save" Then
	Set rs = conn_max.Execute(sql)
	Do While Not rs.EOF
		conn_max.Execute("UPDATE max_adm.HeartCommitteeConf SET" & _
		" Presentation = '" & sqlStr(Request("presentation"&rs("ConfId"))) & "'" & _
		",CarePlan = '" & sqlStr(Request("carePlan"&rs("ConfId"))) & "'" & _
		" WHERE ConfId = " & rs("ConfId"))
	    rs.MoveNext
	Loop
	rs.Close
	Set rs = Nothing
End If
%>
<form action="committee.asp?Committee=<%=Request("Committee")%>" method=post>
<b>Heart Tx Committee <%=Request("Committee")%></b><p/>
<%If Request("btnSubmit") = "Save" Then Response.Write "<font color=purple><b>Save Successful!</b></font>"%>
<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>
<tr bgcolor=lightyellow>
<td align=center><b>Name</td>
<td align=center><b>MRN</td>
<td align=center><b>Status</td>
<td align=center><b>Decision</td>
<td align=center><b>Presentation</td>
<td align=center><b>Care Plan</td></tr>
<%
Set rs = conn_max.Execute(sql)
Do While Not rs.EOF
	If Len(rs("Decision")) > 0 Then
		decision = rs("Decision")
	Else
		decision = "None"
	End If
	decision = "<a target=_blank href=pre-tx/committeeSumry.asp?ID="&rs("PatientID")&"&Referral="&rs("ReferralID")&"&Conf="&rs("ConfId")&">" & decision & "</a><p/>Eval Complete: "
	If rs("EvalComplete") Then
		decision = decision & "Yes"
	ElseIf Not rs("EvalComplete") Then
		decision = decision & "No"
	Else
		decision = decision & "Unknown"
	End If
	If Len(rs("CommComments")) > 0 Then decision = decision & "<p/>" & Replace(rs("CommComments"),vbcrlf,"<br>")
	%>
    <tr valign=top><td><%=rs("PatName")%></td>
    <td><a target=_blank href=<%=Session("max2Url")%>heart/default.aspx?tab=pretx&MRN=<%=rs("MRN")%>&page=vbs/heart/pre-tx/preTxOutcome.asp&ID=<%=rs("PatientID")%>&Referral=<%=rs("ReferralID")%>><%=rs("MRN")%></a></td>
    <td><%=rs("HeartPatientStatus")%></td>
    <td><%=decision%></td>
    <td><textarea style='font:8pt Arial' rows=10 cols=65 name=presentation<%=rs("ConfId")%>><%=rs("Presentation")%></textarea></td>
    <td><textarea style='font:8pt Arial' rows=10 cols=65 name=carePlan<%=rs("ConfId")%>><%=rs("CarePlan")%></textarea></td></tr>
    <%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing%>
</table><table cellpadding=0 cellspacing=0><tr>
<%If job = "Nurse" Then Response.Write "<td width=100><input type=submit name=btnSubmit value=Save style='font:8pt Arial'></td>"%>
<td><input type=button value=Print style='font:8pt Arial' onclick='window.print();'></input></td></tr></table>
</form>
</body>
</html>