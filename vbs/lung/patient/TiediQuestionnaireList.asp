<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
<head><title>Lung Tiedi Questionnaires</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs,job,referralId
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT Job FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If Not rs.EOF Then job = rs(0)
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT d.*,t.ReferralID,t.TxDate" & _
" FROM PatientDemographic d,LungTransplants t" & _
" WHERE d.PatientID = " & Request("ID") & _
" AND d.PatientID = t.PatientID" & _
" AND t.TxDate = (SELECT max(t1.TxDate) FROM LungTransplants t1 WHERE t.PatientID = t1.PatientID)")
If rs.EOF Then
	Response.Write "<p align=center><font color=red><b>Tiedi Questionnaires are only applicable to post-tx patients."
	Response.End
End If
referralId = rs("ReferralID")
%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<td><b><%=rs("PatientType")%>&nbsp;<%=rs("TxDate")%></td>
<td align=right><b>DOB <%=rs("DOB")%></td></tr>
<tr><td colspan=3><hr noshade></td></tr>
</table>
<p><b>Lung Tiedi Questionnaires</b></p>
<%rs.Close
Set rs = Nothing
If Request("btnSubmit") = "Add" Then
    If Len(Request("DoneDt")) = 0 Then
        Response.Write "<p><font color=red><b>Must enter a Date."
        Response.End
    End If
    conn_max.Execute("INSERT INTO LungTiediQuestionnaire (PatientID,ReferralID,DoneDt) VALUES ("&Request("ID")&","&referralId&",'"&Request("DoneDt")&"')")
    conn_max.Close
    Set conn_max = Nothing
    Response.Redirect "TiediQuestionnaire.asp?ID="&Request("ID")&"&Referral="&referralId&"&DoneDt="&Request("DoneDt")
    Response.End
End If%>
<form action="TiediQuestionnaireList.asp?ID=<%=Request("ID")%>" method=post>
<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>
<tr valign=baseline><td>Date</td><td>
<%Set rs = conn_max.Execute("SELECT DoneDt FROM LungTiediQuestionnaire WHERE PatientID = " & Request("ID") & " AND ReferralID = " & referralId & " ORDER BY DoneDt desc")
Do While Not rs.EOF%>
    <a href="TiediQuestionnaire.asp?ID=<%=Request("ID")%>&Referral=<%=referralId%>&DoneDt=<%=rs("DoneDt")%>"><%=rs("DoneDt")%></a><br>
    <%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
If Job = "Nurse" Then Response.Write "<input type=text name=DoneDt onBlur="&Chr(34)&"validate_date(this,'Date')"&Chr(34)&"' maxlength=10 size=7 style='font:10pt Arial'><input type=submit name=btnSubmit value='Add'>"
%>
</td</tr></table>
</form>
</body>
</html>