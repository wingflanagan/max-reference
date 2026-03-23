<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Lung Transplant Early Alert</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rse,rsm,rsd,rsp,antPlan,cnt,htm,msg,ID,action,emails,emailMsg

Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function

ID = Request("ID")
action = Request("action")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rse = conn_max.Execute("SELECT EmployeeID FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
Set rsm = conn_max.Execute("SELECT * FROM LungEmailList WHERE List = 'TxEarly' ORDER BY Name")
Set rsd = conn_max.Execute("SELECT MRN='U'+Replace(HospitalNum,'-',''),FirstName,LastName" & _
" FROM PatientDemographic" & _
" WHERE PatientID = " & ID)
Set rsp = conn_max.Execute("SELECT NotifyPerAntPlan=isnull(p.NotifyPerAntPlan,0),NotifyPerAntPlanAdded=isnull(p.NotifyPerAntPlanAdded,0),p.WaitlistComment" & _
" FROM PatientDemographic d,WorkupLung w,PreTxLungClinical p" & _
" WHERE d.PatientID = " & ID & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = p.ReferralID" & _
" ORDER BY w.ReferralDate desc")

If action = "Preview Email" Then
	Do Until rsm.EOF
		If Request("email"&rsm("ListID")) = "on" Then
			If Len(emails) > 0 Then emails = emails & "; "
			emails = emails & rsm("Email")
		End If
		rsm.MoveNext
	Loop
	emailMsg = emailBody("Preview Email")
	Response.Write "<form action=emailTxEarlyAlert.asp?ID="&ID&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>Lung Transplant Early Alert</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""" & Replace(emailMsg,Chr(34),"''") & """><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu","Lung Transplant Early Alert",Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
	msg = Replace(Request("emailMsg"),"<div bgcolor=white style='font:10pt Arial'>","")
	msg = Replace(msg,"<br>",vbcrlf)
	msg = Replace(msg,"</div>","")
	conn_max.Execute("INSERT INTO LungCommunication (PatientID,ComDate,EmployeeID,Type,Message,CreationDate,EmailTo,Subject)" & _
	" VALUES (" & ID & ",'" & Now() & "'," & rse("EmployeeID") & ",'Email message','" & sqlStr(msg) & "','" & Now() & "','" & Request("emails") & "','Lung Transplant Early Alert')")
Else
    LogAccess "lung",""
	Response.Write "<form action=emailTxEarlyAlert.asp?ID="&ID&" method=post>"&_
	"<input type=submit name=action value='Preview Email'>"&_
	"<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"&_
	"<tr><td colspan=10 align=center>------- <a href=emailListUpd.asp?list=TxEarly target=_blank>Email List</a> -------</td></tr>"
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
		If rsp("NotifyPerAntPlan") Or rsp("NotifyPerAntPlanAdded") Then
			antPlan = "Yes"&vbcrlf&"Patient has perioperative antibiotic plan.  Refer to ORCA / Outpatient Records / Infectious Disease Note from Dr. Erika Lease."
		Else
			antPlan = "No"
		End If
		htm = htm + "<textarea style='font:10pt Arial' rows=5 cols=130 name=body1>Lung Transplant Early Alert for "&rsd("FirstName")&" "&rsd("LastName")&" ("&rsd("MRN")&")"&_
		vbcrlf&vbcrlf&"UNOS Donor ID:"&_
		vbcrlf&"Donor OR Date:"&_
		vbcrlf&"Donor OR Time:"&_
		"</textarea>"&_
        "<br>Donor meets criteria for risk factors for blood-borne disease transmission: "&_
        "<input type=radio name=donorBbd value=Yes>Yes "&_
	    "<input type=radio name=donorBbd value=No>No "&_
	    "<input type=radio name=donorBbd value=Unknown>Unknown"&_
        "<br><textarea style='font:10pt Arial' rows=15 cols=130 name=body2>Recipient UW Admission Date/Time:"&_
		vbcrlf&"Recovering Surgeon:"&_
		vbcrlf&"Recipient UW Admission Date/Time:"&_
		vbcrlf&"Recipient OR Date:"&_
		vbcrlf&"Recipient OR Timing"&_
		vbcrlf&"· In Room:"&_
		vbcrlf&"· Incision:"&_
		vbcrlf&"Implanting Surgeon:"&_
		vbcrlf&"HCV Antibody + Donor?:"&_
		vbcrlf&"HCV NAT + Donor?:"&_
		vbcrlf&"Antibiotic Plan?: "&antPlan&_
		vbcrlf&vbcrlf&rsp("WaitlistComment")&_
		"</textarea>"
	Else
		htm = htm + Replace(Request("body1"),vbcrlf,"<br>")
        htm = htm + "<br>Donor meets criteria for risk factors for blood-borne disease transmission: " & Request("donorBbd") & "<br>"
	    If Request("donorBbd") = "Yes" Then htm = htm & "Discussed with patient: Organ donors may have factors that increase the chance of contracting blood-borne viruses: HIV, HCV, and HBV.  Your donor has risk criteria for contracting blood-borne viruses.  However, your donor has tested negative for HIV, HCV, and HBV using very sensitive tests call nucleic acid testing.  The chance of undetected HIV, HBV, or HCV is very low but never zero, even in donors who do not have risk criteria. Given the risk is never zero for any organ recipient, all patients will have HIV, HBV, and HCV testing about a month after transplant.<br>"
		htm = htm + Replace(Request("body2"),vbcrlf,"<br>")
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
rsp.Close
Set rsp = Nothing
conn_max.Close
Set conn_max = Nothing
%>