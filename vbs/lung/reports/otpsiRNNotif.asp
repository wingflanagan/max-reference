<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title><%=Request("Type")%>-Tx Psychiatric Screening Notification</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rsd,rsu,MRN,htm,action,i,emails,emailMsg
action = Request("action")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rsu = conn_max.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
Set rsd = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
MRN = "U"+Replace(rsd("HospitalNum"),"-","")

If action = "Preview Email" Then
	For i = 1 to 4
		If Request("email"&i) = "on" Then
			If Len(emails) > 0 Then emails = emails & "; "
			emails = emails & Request("addr"&i)
		End If
	Next
	emailMsg = emailBody()
	Response.Write "<form action=otpsiRNNotif.asp?Type="&Request("Type")&"&ID="&Request("ID")&"&OTPSIDate="&Request("OTPSIDate")&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>"&Request("Type")&"-Tx Psychiatric Screening</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""" & Replace(emailMsg,Chr(34),"''") & """><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu",Request("Type")&"-Tx Psychiatric Screening",Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
Else
    LogAccess "lung",Request("ID")
	Response.Write "<form action=otpsiRNNotif.asp?Type="&Request("Type")&"&ID="&Request("ID")&"&OTPSIDate="&Request("OTPSIDate")&" method=post>"&_
	"<input type=submit name=action value='Preview Email'>"&_
	"<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"
	If Request("Type") = "Pre" Then
		Response.Write "<tr><td><input type=checkbox checked name=email1><input type=hidden name=addr1 value='amybaker@uw.edu'>Amy Baker</td></tr>"&_
		"<tr><td><input type=checkbox checked name=email2><input type=hidden name=addr2 value='khoffman@uw.edu'>Kim Hoffman</td></tr>"&_
		"<tr><td><input type=checkbox checked name=email3><input type=hidden name=addr3 value='wagnera@uw.edu'>Angela Wagner</td></tr>"&_
		"<tr><td><input type=checkbox checked name=email4><input type=hidden name=addr4 value='pederk@uw.edu'>Kimberly Pedersen</td></tr>"
	Else
		Response.Write "<tr><td><input type=checkbox checked name=email1><input type=hidden name=addr1 value='uwlungtx@uw.edu'>Lung Post-Tx Team</td></tr>"&_
		"<tr><td><input type=checkbox checked name=email2><input type=hidden name=addr2 value='wagnera@uw.edu'>Angela Wagner</td></tr>"
	End If
	Response.Write "</table><br>"&emailBody()
End If
%>
</form></body></html>
<%
Function emailBody()
	htm = "<div bgcolor=white style='font:10pt Arial'>"&_
	"<a target=_blank href='https://"&Request.ServerVariables("HTTP_HOST")&"/vbs/lung/patient/otpsi"&Request("Type")&".asp?ID="&Request("ID")&"&OTPSIDate="&Request("OTPSIDate")&"'>Click</a>" & _
	" to review the "&Request("Type")&"-Tx Psychiatric Screening</a> for "&rsd("FirstName")&" "&rsd("LastName")&" ("&MRN&").&nbsp;&nbsp;"
	If Len(action) = 0 Then
		htm = htm + "<br><textarea style='font:10pt Arial' rows=8 cols=100 name=body1></textarea>"
	Else
		htm = htm + Replace(Request("body1"),vbcrlf,"<br>")
	End If
	htm = htm + "</div>"
	emailBody = htm
End Function
rsu.Close
Set rsu = Nothing
rsd.Close
Set rsd = Nothing
conn_max.Close
Set conn_max = Nothing
%>