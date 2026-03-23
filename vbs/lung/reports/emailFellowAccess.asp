<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Lung Tx Fellow MAX Access</title>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs,from,msg
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT EmployFName FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If Not rs.EOF Then from = rs(0)
rs.Close
Set rs = Nothing
If Len(Request("action")) = 0 Then
	msg = "<div bgcolor=white style='font:10pt Arial'>" & _
	"<p>Kay, do you approve of granting temporary MAX-Lung read-only access to the below lung tx fellows?</p>" & _
	"<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>" & _
	"<tr bgcolor=lightyellow><td align=center>Name</td><td align=center>User Id</td><td align=center>Access Start</td><td align=center>Access End</td></tr>"
	Set rs = conn_max.Execute("SELECT * FROM FellowUsers WHERE Approved = 0 ORDER BY UserName")
	Do Until rs.EOF
		msg = msg & "<tr><td>"&rs("UserName")&"</td><td>"&rs("UserLogin")&"</td><td>"&rs("AccessBeg")&"</td><td>"&rs("AccessEnd")&"</td></tr>"
		rs.MoveNext
	Loop
	rs.Close
	Set rs = Nothing
	msg = msg & "</table><p>" & from & "</p></div>"
	Response.Write "<form action=emailFellowAccess.asp method=post><input type=submit name=action value='Send Email'><input type=hidden name=msg value=""" & msg & """></form>" & msg
Else
	sendMail Session("user_id")&"@uw.edu","kwicks@uw.edu",Session("user_id")&"@uw.edu,arich@uw.edu","Lung Tx Fellow MAX-Lung Access",Request("msg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
End If
conn_max.Close
Set conn_max = Nothing
%>
</body></html>