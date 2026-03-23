<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Referral Decision Notification</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rse,rs,userName,cnt,htm,msg,action,emails,emailMsg
action = Request("action")
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rse = conn_max.Execute("SELECT EmployFName FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If Not rse.EOF Then userName = rse(0)
rse.Close
Set rse = Nothing
Set rse = conn_max.Execute("SELECT * FROM LungEmployees" & _
" WHERE EmployeeLogin in ('cdr24','lolo107') AND Inactive = 0" & _
" ORDER BY EmployLName")
Set rs = Server.CreateObject("ADODB.Recordset")
rs.Open "SELECT MRN='U'+Replace(d.HospitalNum,'-',''),d.FirstName,d.LastName,w.*" & _
" FROM PatientDemographic d,WorkupLung w" & _
" WHERE d.PatientID = " & Request("ID") & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = " & Request("Referral"),conn_max,1,3
If action = "Preview Email" Then
	Do Until rse.EOF
		If Request("email"&rse("EmployeeID")) = "on" Then
			If Len(emails) > 0 Then emails = emails & "; "
			emails = emails & rse("Email")
		End If
		rse.MoveNext
	Loop
	emailMsg = emailBody("Preview Email")
	Response.Write "<form action=emailRefDecision.asp?ID="&Request("ID")&"&Referral="&Request("Referral")&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>Referral Decision for "&rs("FirstName")&" "&rs("LastName")&" "&rs("MRN")&"</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""<html><body bgcolor=white style='font:10pt Arial'>" & Replace(emailMsg,Chr(34),"'") & "</body></html>""><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu","Referral Decision for "&rs("FirstName")&" "&rs("LastName")&" "&rs("MRN"),Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
Else
    LogAccess "lung",""
	Response.Write "<form action=emailRefDecision.asp?ID="&Request("ID")&"&Referral="&Request("Referral")&" method=post>"&_
	"<input type=submit name=action value='Preview Email'>"&_
	"<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"
	Do Until rse.EOF
		If cnt = 7 Then
			Response.Write "</tr><tr>"
			cnt = 0
		End If
		Response.Write "<td><input type=checkbox name=email" & rse("EmployeeID") & ">" & rse("EmployFName") & " " & rse("EmployLName") & "</td>"
		cnt = cnt + 1
		rse.MoveNext
	Loop
	Response.Write "</table><p/>"&emailBody("")
End If
%>
</form></body></html>
<%
Function emailBody(action)
	If Len(action) = 0 Then
	    htm = "<textarea style='font:10pt Arial' rows=7 cols=100 name=txt1>Regarding the below referral decision for "&rs("FirstName")&" "&rs("LastName")&" "&rs("MRN")&",...</textarea>" & _
		"<p/>"&rd()&"<p/><textarea style='font:10pt Arial' rows=4 cols=100 name=txt2>Thank you,"&vbcrlf&userName&"</textarea>"
	Else
		htm = "<div>"&Replace(Request("txt1"),vbcrlf,"<br>")&"</div><p/>"&rd()&"<p/>"&Replace(Request("txt2"),vbcrlf,"<br>")
	End If
	emailBody = htm
End Function

Function rd()
    rd = "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"
    rd = rd & "<tr bgcolor=lightyellow><td colspan=2>Schedule Appts</td></tr>"
    rd = rd & "<tr bgcolor='#E0FFFF'><td colspan=2>Schedule patient after financial clearance for:</td></tr>"
    If rs("rdsTxMD") Then rd = rd & "<tr><td>Lung Tx MD</td><td>" & rs("rdsTxMDc") & "</td></tr>"
    If rs("rdsSW") Then rd = rd & "<tr><td>SW</td><td>" & rs("rdsSWc") & "</td></tr>"
    If rs("rdsNut") Then rd = rd & "<tr><td>Nutrition</td><td>" & rs("rdsNutc") & "</td></tr>"
    If rs("rdsPsy") Then rd = rd & "<tr><td>Psych</td><td>" & rs("rdsPsyc") & "</td></tr>"
    If rs("rdsCard") Then rd = rd & "<tr><td>Cardiology</td><td>" & rs("rdsCardc") & "</td></tr>"
    If rs("rdsHep") Then rd = rd & "<tr><td>Hepatology</td><td>" & rs("rdsHepc") & "</td></tr>"
    If rs("rdsNeph") Then rd = rd & "<tr><td>Nephrology</td><td>" & rs("rdsNephc") & "</td></tr>"
    If Len(rs("rdsOther")) > 0 Then rd = rd & "<tr><td>Other</td><td>" & rs("rdsOther") & "</td></tr>"
    rd = rd & "<tr bgcolor=lightyellow><td colspan=2>Additional Testing/Steps Needed</td></tr>"
    rd = rd & "<tr bgcolor='#E0FFFF'><td colspan=2>Patient requires RN review prior to scheduling for:</td></tr>"
    If rs("rdaWt") Then rd = rd & "<tr><td>Weight</td><td>" & rs("rdaWtc") & "</td></tr>"
    If rs("rdaCare") Then rd = rd & "<tr><td>Caregivers</td><td>" & rs("rdaCarec") & "</td></tr>"
    If rs("rdaCT") Or rs("rdaEcho") Or rs("rda6MWT") Or rs("rdaLab") Then
    	rd = rd & "<tr><td colspan=2>Diagnostic Testing</td></tr>"
    	If rs("rdaCT") Then rd = rd & "<tr><td>- CT Chest</td><td>" & rs("rdaCtc") & "</td></tr>"
    	If rs("rdaEcho") Then rd = rd & "<tr><td>- Echo</td><td>" & rs("rdaEchoc") & "</td></tr>"
    	If rs("rda6MWT") Then rd = rd & "<tr><td>- 6 MWT</td><td>" & rs("rda6MWTc") & "</td></tr>"
    	If rs("rdaLab") Then rd = rd & "<tr><td>- Labs</td><td>" & rs("rdaLabc") & "</td></tr>"
    End If
    If rs("rdaNCS") Then rd = rd & "<tr><td>Nicotine or Cannabinoid Screening</td><td>" & rs("rdaNCSc") & "</td></tr>"
    If Len(rs("rdaOtherp")) > 0 Then rd = rd & "<tr><td>Other</td><td>" & rs("rdaOtherp") & "</td></tr>"
    rd = rd & "<tr bgcolor='#E0FFFF'><td colspan=2>Once reviewed, proceed with scheduling for:</td></tr>"
    If rs("rdaTxMD") Then rd = rd & "<tr><td>Lung Tx MD</td><td>" & rs("rdaTxMDc") & "</td></tr>"
    If rs("rdaSW") Then rd = rd & "<tr><td>SW</td><td>" & rs("rdaSWc") & "</td></tr>"
    If rs("rdaNut") Then rd = rd & "<tr><td>Nutrition</td><td>" & rs("rdaNutc") & "</td></tr>"
    If rs("rdaPsy") Then rd = rd & "<tr><td>Psych</td><td>" & rs("rdaPsyc") & "</td></tr>"
    If rs("rdaCard") Then rd = rd & "<tr><td>Cardiology</td><td>" & rs("rdaCardc") & "</td></tr>"
    If rs("rdaHep") Then rd = rd & "<tr><td>Hepatology</td><td>" & rs("rdaHepc") & "</td></tr>"
    If rs("rdaNeph") Then rd = rd & "<tr><td>Nephrology</td><td>" & rs("rdaNephc") & "</td></tr>"
    If Len(rs("rdaOthero")) > 0 Then rd = rd & "<tr><td>Other</td><td>" & rs("rdaOthero") & "</td></tr>"
    If rs("rdcBMIH") Or rs("rdcBMIL") Or rs("rdcSmoke") Or rs("rdcChew") Or rs("rdcMar") Or rs("rdcLOC") Or rs("rdcII") Or rs("rdcMC") Or rs("rdcPNI") Or rs("rdcURP") Or Len(rs("rdcOther")) > 0 Then
    	rd = rd & "<tr bgcolor=lightyellow><td colspan=2>Close Referral</td></tr>"
    	rd = rd & "<tr bgcolor='#E0FFFF'><td colspan=2>Reasons:</td></tr>"
    	If rs("rdcBMIH") Then rd = rd & "<tr><td>BMI high</td><td>" & rs("rdcBMIHc") & "</td></tr>"
    	If rs("rdcBMIL") Then rd = rd & "<tr><td>BMI low</td><td>" & rs("rdcBMILc") & "</td></tr>"
    	If rs("rdcSmoke") Then rd = rd & "<tr><td>Smoking</td><td>" & rs("rdcSmokec") & "</td></tr>"
    	If rs("rdcChew") Then rd = rd & "<tr><td>Chewing</td><td>" & rs("rdcChewc") & "</td></tr>"
    	If rs("rdcMar") Then rd = rd & "<tr><td>Marijuana</td><td>" & rs("rdcMarc") & "</td></tr>"
    	If rs("rdcLOc") Then rd = rd & "<tr><td>Lack of Caregivers</td><td>" & rs("rdcLOCc") & "</td></tr>"
    	If rs("rdcII") Then rd = rd & "<tr><td>Insufficient or lack of insurance</td><td>" & rs("rdcIIc") & "</td></tr>"
    	If rs("rdcMc") Then rd = rd & "<tr><td>Medical Contraindication</td><td>" & rs("rdcMCc") & "</td></tr>"
    	If rs("rdcPNI") Then rd = rd & "<tr><td>Patient not interested</td><td>" & rs("rdcPNIc") & "</td></tr>"
    	If rs("rdcURP") Then rd = rd & "<tr><td>Unable to reach Patient</td><td>" & rs("rdcURPc") & "</td></tr>"
    	If Len(rs("rdcOther")) > 0 Then rd = rd & "<tr><td>Other</td><td>" & rs("rdcOther") & "</td></tr>"
    End If
    rd = rd & "</table>"
End Function

rse.Close
Set rse = Nothing
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>