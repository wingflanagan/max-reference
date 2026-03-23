<%Option Explicit
Dim conn_max,rs,list,listId
list = Request("list")
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM HeartEmailList WHERE List = '" & list & "' ORDER BY Name")
%>
<html><title>Email List Update</title><body bgcolor=white>
<form action=emailListUpd.asp?list=<%=list%> method=post>
<table cellpadding=0 cellspacing=0 style='font:10pt Arial'><td><b>Heart <%=list%> Notification Email List</td>
<td width=50></td><td><input type=submit name=submitBtn value=Save>
<%If Request("submitBtn") = "Save" Then Response.Write "<font color=purple><b>Save Successful!</b></font>"%>
</td></tr></table>
<%
If Request("submitBtn") = "Save" Then
	If Len(Trim(Request("name"))) > 0 And Len(Trim(Request("email"))) > 0 Then
		conn_max.Execute("INSERT INTO HeartEmailList VALUES ('" & list & "','" & sqlStr(Request("name")) & "','" & sqlStr(Request("email")) & "')")
	End If
	Do Until rs.EOF
		listID = rs("ListID")
		If Len(Trim(Request("name"&listId))) > 0 And Len(Trim(Request("email"&listId))) > 0 Then
			conn_max.Execute("UPDATE HeartEmailList" & _
			" SET Name = '" & sqlStr(Request("name"&listId)) & "',Email = '" & sqlStr(Request("email"&listId)) & "'" & _
			" WHERE List = '" & list & "'" & _
			" AND ListID = " & listId)
		Else
			conn_max.Execute("DELETE FROM HeartEmailList" & _
			" WHERE List = '" & list & "'" & _
			" AND ListID = " & listId)
		End If
		rs.MoveNext
	Loop
	rs.MoveFirst
End If
%>
<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>
<tr bgcolor=lightyellow><td align=center>Last, First Name</td><td align=center>Email</td></tr>
<tr><td><input type=text size=50 maxlength=75 name=name style='font:8pt Arial'></td>
<td><input type=text size=50 maxlength=50 name=email style='font:8pt Arial'></td></tr>
<%
Do Until rs.EOF%>
	<tr><td><input type=text size=50 maxlength=75 name=name<%=rs("ListID")%> value="<%=rs("Name")%>" style="font:8pt Arial"></td>
	<td><input type=text size=50 maxlength=50 name=email<%=rs("ListID")%> value="<%=rs("Email")%>" style="font:8pt Arial"></td></tr>
	<%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing

Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
%>
</table><input type=submit name=submitBtn value=Save>
</form></body></html>