<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Tx Committee Notification</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rse,rsc,cnt,pts,htm,msg,committeeDt,action,emails,emailMsg
committeeDt = Request("Committee")
action = Request("action")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rse = conn_max.Execute("SELECT * FROM LungEmailList WHERE List = 'Committee' ORDER BY Name")
Set rsc = conn_max.Execute("SELECT distinct MRN='U'+Replace(d.HospitalNum,'-',''),d.FirstName,d.LastName" & _
" FROM LungCommitteeConf c,WorkupLung w,PatientDemographic d" & _
" WHERE c.Committee = '" & committeeDt & "'" & _
" AND c.ReferralID = w.ReferralID" & _
" AND w.PatientID = d.PatientID" & _
" ORDER BY d.FirstName,d.LastName,MRN")

If action = "Preview Email" Then
	Do Until rse.EOF
		If Request("email"&rse("ListID")) = "on" Then
			If Len(emails) > 0 Then emails = emails & "; "
			emails = emails & rse("Email")
		End If
		rse.MoveNext
	Loop
	emailMsg = emailBody("Preview Email")
	Response.Write "<form action=emailCommitteeNotif.asp?Committee="&committeeDt&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>Lung Tx Committee "&committeeDt&"</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""" & Replace(emailMsg,Chr(34),"'") & """><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu","Lung Tx Committee "&committeeDt,Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
Else
    LogAccess "lung",""
	Response.Write "<form action=emailCommitteeNotif.asp?Committee="&committeeDt&" method=post>"&_
	"<input type=submit name=action value='Preview Email'>"&_
	"<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"&_
	"<tr><td colspan=7 align=center>------- <a href=emailListUpd.asp?list=Committee target=_blank>Email List</a> -------</td></tr>"
	Do Until rse.EOF
		If cnt = 7 Then
			Response.Write "</tr><tr>"
			cnt = 0
		End If
		Response.Write "<td><input type=checkbox checked name=email" & rse("ListID") & ">" & rse("Name") & "</td>"
		cnt = cnt + 1
		rse.MoveNext
	Loop
	Response.Write "</table><p/>"&emailBody("")
End If
%>
</form></body></html>
<%
Function emailBody(action)
	pts = 0
	htm = "<div bgcolor=white style='font:10pt Arial'>"
	If Len(action) = 0 Then
		htm = htm + "<textarea style='font:10pt Arial' rows=40 cols=130 name=body1>"
		Do While Not rsc.EOF
			htm = htm + vbcrlf&rsc("FirstName")&" "&rsc("LastName")&"  "&rsc("MRN")
			pts = pts + 1
    		rsc.MoveNext
		Loop
		If pts > 0 Then htm = htm + vbcrlf&"Move the above patients to an appropriate category below."&vbcrlf&vbcrlf
		htm = htm + "<b>The next meeting of the Lung Transplant Committee is scheduled for "&committeeDt&" at hh:mm am/pm in Conference Room ?.</b>"&_
		vbcrlf&vbcrlf&"The agenda is as follows:"&_
		vbcrlf&vbcrlf&"<b><u>Cardiology Review only:</u></b>"&_
		vbcrlf&vbcrlf&"(patients)"&_
		vbcrlf&vbcrlf&"<b><u>UW Medicine Listing Candidates:</u></b>"&_
		vbcrlf&vbcrlf&"(patients)"&_
		vbcrlf&vbcrlf&"<b><u>VA Listing Candidates:</u></b>"&_
		vbcrlf&vbcrlf&"(patients)"&_
		vbcrlf&vbcrlf&"<b><u>Re-Discussion:</u></b>"&_
		vbcrlf&vbcrlf&"(patients)"&_
		vbcrlf&vbcrlf&"<b><u>Annual Review:</u></b>"&_
		vbcrlf&vbcrlf&"(patients)"&_
		vbcrlf&vbcrlf&"<b><u>New Referral:</u></b>"&_
		vbcrlf&vbcrlf&"(patients)"&_
		vbcrlf&vbcrlf&"<b><u>Topic:</u></b>"&_
		vbcrlf&vbcrlf&"(patients)"&_
		vbcrlf&vbcrlf&"We have arranged for the weekly selection meeting to be available remotely via <font color=red>Zoom</font>.  You may use the following instructions:"&_
		vbcrlf&vbcrlf&"<font color=red>Join Zoom Meeting"&_
		vbcrlf&"https://uw-phi.zoom.us/j/326620311?pwd=dWNHaHhYR3hpMG4veEFoL3Z3WTI4QT09"&_
		vbcrlf&"Meeting ID: 326-620-311"&_
		vbcrlf&"Passcode: 424"&_
		vbcrlf&vbcrlf&"One Tap Mobile"&_
		vbcrlf&"+12532158782,,326620311# US (Tacoma)"&_
        vbcrlf&"+12063379723,,326620311# US (Seattle)</font>"&_
		"</textarea>"
	Else
		htm = htm + Replace(Request("body1"),vbcrlf,"<br>")
	End If
	htm = htm + "</div>"
	emailBody = htm
End Function

rse.Close
Set rse = Nothing
rsc.Close
Set rsc = Nothing
conn_max.Close
Set conn_max = Nothing
%>