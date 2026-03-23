<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
<head><title>MAX FFP List</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))%>
<table width=635 border=0 cellpadding=2 cellspacing=0 style='font:11pt Arial;color:purple'>
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<td><b><%=rs("PatientType")%></td>
<td align=right><b>DOB <%=rs("DOB")%></td></tr>
<tr><td colspan=3><hr noshade size=1></td></tr>
<tr><td colspan=2><font color=black><b>Physical Activity and Exhaustion Scoring</b></td><td align=right>
<input type=button value="Patient QNR" onclick="window.open('physActivityForm.asp?ID=<%=Request("ID")%>')"></td></tr>
</table>
<%rs.Close
If Request("btnSubmit") = "Add" Then
    If Len(Request("ffpDate")) = 0 Then
        Response.Write "<p><font color=red><b>Must enter a Date."
        Response.End
    End If
    Set rs = conn_max.Execute("SELECT * FROM physActivity WHERE PatientID = "&Request("ID")&" AND ReferralID = "&Request("Referral") &" AND ffpDate = '"&Request("ffpDate")&"'")
	If rs.EOF Then conn_max.Execute("INSERT INTO physActivity (PatientID,ReferralID,ffpDate) VALUES ("&Request("ID")&","&Request("Referral")&",'"&Request("ffpDate")&"')")
	rs.Close
	Set rs = Nothing
    conn_max.Close
    Set conn_max = Nothing
    Response.Redirect "physActivity.asp?ID="&Request("ID")&"&Referral="&Request("Referral")&"&ffpDate="&Request("ffpDate")
    Response.End
End If%>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Date<br>
<form action="physActivityList.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>" method=post>
<input type=text name=ffpDate onBlur="validate_date(this,'Date')" maxlength=10 size=7 style="font:10pt Arial"><input type=submit name=btnSubmit value="Add"><br>
<%Set rs = conn_max.Execute("SELECT ffpDate FROM physActivity WHERE PatientID = "&Request("ID")&" ORDER BY ffpDate desc")
Do While Not rs.EOF%>
    <a href="physActivity.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>&ffpDate=<%=rs("ffpDate")%>"><%=rs("ffpDate")%></a><br>
    <%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing%>
</form>
</body>
</html>