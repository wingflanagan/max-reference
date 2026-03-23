<%Option Explicit
Dim conn_max,conn_mind,rs,rsf,nurse,admin,sql,UserLogin,reqAp
Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
Set rs = conn_max.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "' And Job = 'Nurse'")
If Not rs.EOF Then nurse = "True"
rs.Close
Set rs = Nothing
Set rs = conn_max.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" & Session("user_id") & "' And Admin = 1")
If Not rs.EOF Then admin = "True"
rs.Close
Set rs = Nothing
Set rsf = conn_max.Execute("SELECT * FROM FellowUsers ORDER BY UserName")
%>
<html><title>Lung Tx Fellows MAX Access</title>
<body bgcolor=white style='font:10pt Arial'>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<p><b>Lung Tx Fellows MAX Access</b></p>
<form action=fellowAccess.asp method=post>
<%
If Request("submitBtn") = "Save" Or Request("submitBtn") = "Request Approvals" Then
	UserLogin = LCase(Trim(Request("UserLogin")))
	If Len(Trim(Request("UserName"))) > 0 And Len(UserLogin) > 0 And Len(Request("AccessBeg")) > 0 And Len(Request("AccessEnd")) > 0 Then
		Set rs = conn_max.Execute("SELECT * FROM FellowUsers WHERE UserLogin = '" & UserLogin & "'")
		If Not rs.EOF Then
			Response.Write "<font color=red><b>User " & UserLogin & " already exists."
			Response.End
		End If
		rs.Close
		Set rs = Nothing
		Set rs = conn_mind.Execute("SELECT * FROM users WHERE user_id = '" & UserLogin & "'")
		If rs.EOF Then
			Response.Write "<font color=red><b>User " & UserLogin & " doesn't exist in Epic."
			Response.End
		End If
		rs.Close
		Set rs = Nothing
		conn_max.Execute("INSERT INTO FellowUsers VALUES ('" & UserLogin & "','" & sqlStr(Request("UserName")) & "','" & Request("AccessBeg") & "','" & Request("AccessEnd") & "',0)")
	End If
	Do Until rsf.EOF
		UserLogin = rsf("UserLogin")
		If Len(Trim(Request("UserName"&UserLogin))) > 0 And Len(Trim(Request("AccessBeg"&UserLogin))) And Len(Trim(Request("AccessEnd"&UserLogin))) > 0 Then
			sql = "UPDATE FellowUsers SET UserName = '" & sqlStr(Request("UserName"&UserLogin)) & "',AccessBeg = '" & Request("AccessBeg"&UserLogin) & "',AccessEnd = '" & Request("AccessEnd"&UserLogin) & "'"
			If admin Then
				If Request("Approved"&UserLogin) = 1 Then
					sql = sql & ",Approved = 1"
					Set rs = conn_max.Execute("SELECT * FROM Users WHERE UserLogin = '" & UserLogin & "'")
					If rs.EOF Then conn_max.Execute("INSERT INTO Users (UserLogin,UserName,FullRead,FullAccess,FullDental,FullBiopsy,LungFullAccess,FullInsurance,HTNFullAccess,HeartFullAccess,CardSurgAccess" & _
					",ProtocolAccess,IDFullAccess,OHANAFullAccess,DonorFullAccess,CommAccess) VALUES ('" & UserLogin & "','" & sqlStr(Request("UserName"&UserLogin)) & "',1,0,0,0,0,0,0,0,0,0,0,0,0,0)")
					rs.Close
					Set rs = Nothing
				Else
					sql = sql & ",Approved = 0"
				End If
			End If
			conn_max.Execute(sql & " WHERE UserLogin = '" & UserLogin & "'")
		ElseIf admin Then
			conn_max.Execute("DELETE FROM FellowUsers WHERE UserLogin = '" & UserLogin & "'")
		End If
		rsf.MoveNext
	Loop
	rsf.Close
	Set rsf = Nothing
End If
If Request("submitBtn") = "Request Approvals" Then Response.Redirect "emailFellowAccess.asp"
%>
<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>
<tr bgcolor=lightyellow><td align=center>Name</td><td align=center>User Id</td><td align=center>Access Start</td><td align=center>Access End</td><td align=center>Approved</td></tr>
<tr><td><input type=text size=30 maxlength=50 name=UserName></td>
<td><input type=text size=8 maxlength=8 name=UserLogin></td>
<td><input type=text size=10 maxlength=10 name=AccessBeg onBlur="validate_date(this,'Access Start Date')"></td>
<td><input type=text size=10 maxlength=10 name=AccessEnd onBlur="validate_date(this,'Access End Date')"></td>
<td></td></tr>
<%
Set rs = conn_max.Execute("SELECT * FROM FellowUsers ORDER BY UserName")
Do Until rs.EOF%>
	<tr><td><input type=text size=30 maxlength=50 name=UserName<%=rs("UserLogin")%> value="<%=rs("UserName")%>"></td>
	<td><%=rs("UserLogin")%></td>
	<td><input type=text size=10 maxlength=10 name=AccessBeg<%=rs("UserLogin")%> value="<%=rs("AccessBeg")%>" onBlur="validate_date(this,'Access Start Date')"></td>
	<td><input type=text size=10 maxlength=10 name=AccessEnd<%=rs("UserLogin")%> value="<%=rs("AccessEnd")%>" onBlur="validate_date(this,'Access End Date')"></td><td align=center>
	<%If admin Then%>
		<input type=checkbox name=Approved<%=rs("UserLogin")%> value=1
		<%If rs("Approved") Then
			Response.Write " CHECKED"
		Else
			reqAp = "True"
		End If
		Response.Write ">"
	ElseIf rs("Approved") Then
		Response.Write "Yes"
	Else
		Response.Write "No"
		reqAp = "True"
	End If
	Response.Write "</td></tr>"
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
conn_mind.Close
Set conn_mind = Nothing
Response.Write "</table>"
If nurse Then
	Response.Write "<input type=submit name=submitBtn value=Save>"
	If reqAp Then Response.Write " <input type=submit name=submitBtn value='Request Approvals'>"
End If%>
</form></body></html>