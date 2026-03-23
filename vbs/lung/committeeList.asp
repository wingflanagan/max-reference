<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
<head><title>Tx Committees</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

If Request("btnSubmit") = "Add" Then
    If Len(Request("Committee")) = 0 Then
        Response.Write "<p><font color=red><b>Must enter a Date."
        Response.End
    End If
    conn_max.Execute("INSERT INTO LungCommittee (Committee) VALUES ('" & Request("Committee") & "')")
    conn_max.Close
    Set conn_max = Nothing
    Response.Redirect "committee.asp?Committee="&Request("Committee")
    Response.End
End If%>
<form action=committeeList.asp method=post>
<p><b>Lung Tx Committees</b></p>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Date<br>
<%Set rs = conn_max.Execute("SELECT Job FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If rs("Job") = "Nurse" Then%>
	<input type=text name=Committee onBlur="validate_date(this,'Date')" maxlength=10 size=7 style="font:10pt Arial">
	<input type=submit name=btnSubmit value="Add">
<%End If
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT Committee FROM LungCommittee ORDER BY Committee desc")
Do While Not rs.EOF%>
    <br><a href="committee.asp?Committee=<%=rs("Committee")%>"><%=rs("Committee")%></a>
    <%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing%>
</form>
</body>
</html>