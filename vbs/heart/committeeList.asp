<%Option Explicit%>
<html>
<head><title>Tx Committees</title></head>
<body bgcolor=white style='font:10pt Arial'>
<b>Heart Tx Committees</b><br>
<%Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT distinct Committee FROM max_adm.HeartCommitteeConf ORDER BY Committee desc")
Do While Not rs.EOF%>
    <br><a href="committee.asp?Committee=<%=rs("Committee")%>"><%=rs("Committee")%></a>
    <%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing%>
</body>
</html>