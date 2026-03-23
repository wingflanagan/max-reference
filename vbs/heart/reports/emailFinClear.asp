<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Heart Transplant Financial Clearance</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rse,rsm,rsd,cnt,htm,msg,ID,action,emails,emailMsg

Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function

ID = Request("ID")
action = Request("action")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rse = conn_max.Execute("SELECT EmployeeID FROM HeartEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
Set rsm = conn_max.Execute("SELECT * FROM HeartEmailList WHERE List = 'FinClear' ORDER BY Name")
Set rsd = conn_max.Execute("SELECT MRN='U'+Replace(HospitalNum,'-',''),FirstName,LastName" & _
" FROM PatientDemographic d" & _
" WHERE PatientID = " & ID)

If action = "Preview Email" Then
	Do Until rsm.EOF
		If Request("email"&rsm("ListID")) = "on" Then
			If Len(emails) > 0 Then emails = emails & "; "
			emails = emails & rsm("Email")
		End If
		rsm.MoveNext
	Loop
	emailMsg = emailBody("Preview Email")
	Response.Write "<form action=emailFinClear.asp?ID="&ID&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>Heart Transplant Financial Clearance</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""" & Replace(emailMsg,Chr(34),"''") & """><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu","Heart Transplant Financial Clearance",Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
	msg = Replace(Request("emailMsg"),"<div bgcolor=white style='font:10pt Arial'>","")
	msg = Replace(msg,"<br>",vbcrlf)
	msg = Replace(msg,"</div>","")
	conn_max.Execute("INSERT INTO HeartCommunication (PatientID,ComDate,EmployeeID,Type,Message,CreationDate,EmailTo,Subject)" & _
	" VALUES (" & ID & ",'" & Now() & "'," & rse("EmployeeID") & ",'Email message','" & sqlStr(msg) & "','" & Now() & "','" & Request("emails") & "','Heart Transplant Financial Clearance')")
Else
    LogAccess "heart",""
	Response.Write "<form action=emailFinClear.asp?ID="&ID&" method=post>"&_
	"<input type=submit name=action value='Preview Email'>"&_
	"<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"&_
	"<tr><td colspan=7 align=center>------- <a href=emailListUpd.asp?list=FinClear target=_blank>Email List</a> -------</td></tr>"
	Do Until rsm.EOF
		If cnt = 7 Then
			Response.Write "</tr><tr>"
			cnt = 0
		End If
		Response.Write "<td><input type=checkbox checked name=email" & rsm("ListID") & ">" & rsm("Name") & "</td>"
		cnt = cnt + 1
		rsm.MoveNext
	Loop
	Response.Write "</table><p/>"&emailBody("")
End If
%>
</form></body></html>
<%
Function emailBody(action)
	htm = "<div bgcolor=white style='font:10pt Arial'>"
	If Len(action) = 0 Then
		htm = htm + "<textarea style='font:10pt Arial' rows=10 cols=100 name=body1>Heart Transplant Financial Clearance for "&rsd("FirstName")&" "&rsd("LastName")&" ("&rsd("MRN")&")</textarea>"
	Else
		htm = htm + Replace(Request("body1"),vbcrlf,"<br>")
	End If
	htm = htm + "</div>"
	emailBody = htm
End Function
rse.Close
Set rse = Nothing
rsm.Close
Set rsm = Nothing
rsd.Close
Set rsd = Nothing
conn_max.Close
Set conn_max = Nothing
%>