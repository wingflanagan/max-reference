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

Set rse = conn_max.Execute("SELECT EmployeeID FROM Employees WHERE EmployeeLogin = '" & Session("user_id") & "'")

Set rsd = conn_max.Execute("SELECT MRN='U'+Replace(HospitalNum,'-',''),FirstName,LastName" & _
" FROM PatientDemographic d" & _
" WHERE PatientID = " & ID)

	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu","Heart Transplant Financial Clearance",Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
	msg = Replace(Request("emailMsg"),"<div bgcolor=white style='font:10pt Arial'>","")
	msg = Replace(msg,"<br>",vbcrlf)
	msg = Replace(msg,"</div>","")
	conn_max.Execute("INSERT INTO HeartCommunication (PatientID,ComDate,EmployeeID,Type,Message,CreationDate,EmailTo,Subject)" & _
	" VALUES (" & ID & ",'" & Now() & "'," & rse("EmployeeID") & ",'Email message','" & sqlStr(msg) & "','" & Now() & "','" & Request("emails") & "','Heart Transplant Financial Clearance')")


%>
</body></html>
<%

rse.Close
Set rse = Nothing

rsd.Close
Set rsd = Nothing
conn_max.Close
Set conn_max = Nothing
%>