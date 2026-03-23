<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Tx Notification</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,conn_mindu,conn_mindh,rsu,rse,rsd,rsw,rsp,rst,rss,rsr,rsr1,rsn,rsn1,rsa
Dim MRN,heartType,lab,cnt,htm,msg,action,emails,emailMsg,invalidEmail,result
action = Request("action")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")

Set rsu = conn_max.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '"&Session("user_id")&"'")
Set rse = conn_max.Execute("SELECT * FROM HeartEmailList WHERE List = 'Tx' ORDER BY Name")
Set rsd = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
Set rsw = conn_max.Execute("SELECT * FROM WorkupHeart WHERE ReferralID = " & Request("Referral"))
Set rsp = conn_max.Execute("SELECT * FROM PreTxHeartClinical WHERE ReferralID = " & Request("Referral"))
Set rst = conn_max.Execute("SELECT * FROM HeartTransplants WHERE ReferralID = " & Request("Referral"))
Set rss = conn_max.Execute("SELECT * FROM HeartAttendings WHERE UPIN = '" & rst("Surgeon1ID") & "'")
Set rsr = conn_max.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '" & rst("ProcSurg") & "'")
Set rsr1 = conn_max.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '" & rst("ProcSurg1") & "'")
Set rsn = conn_max.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '" & rst("ProcNurse") & "'")
Set rsn1 = conn_max.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '" & rst("ProcNurse1") & "'")
Set rsa = conn_max.Execute("SELECT ph.* FROM Providers pr,Physicians ph" & _
" WHERE pr.PatientID = " & Request("ID") & _
" AND pr.Inactive = 0" & _
" AND pr.Attending = 1" & _
" AND pr.PhysicianID = ph.PhysicianID" & _
" ORDER BY ph.LName,ph.FName")
MRN = "U"+Replace(rsd("HospitalNum"),"-","")

If action = "Preview Email" Then
	Do Until rse.EOF
		If Request("email"&rse("ListID")) = "on" Then
			If InStr(rse("Email"),"@") = 0 Then
				Response.Write "<font color=red>"&rse("Name")&"'s email is invalid!</font><br>"
				invalidEmail = vbTrue
			Else
				If Len(emails) > 0 Then emails = emails & "; "
				emails = emails & rse("Email")
			End If
		End If
		rse.MoveNext
	Loop
	If invalidEmail Then Response.End
	emailMsg = emailBody("Preview Email")
	Response.Write "<form action=emailTxNotif.asp?ID="&Request("ID")&"&Referral="&Request("Referral")&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>" & rsw("Organ") & " Tx " & rst("TxDate") & "</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""" & Replace(emailMsg,Chr(34),"'") & """><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu",rsw("Organ")&" Tx "&rst("TxDate"),Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
Else
    LogAccess "heart",Request("ID")
	Response.Write "<form action=emailTxNotif.asp?ID="&Request("ID")&"&Referral="&Request("Referral")&" method=post>"&_
	"<input type=submit name=action value='Preview Email'>"&_
	"<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"&_
	"<tr><td colspan=7 align=center>------- <a href=emailListUpd.asp?list=Tx target=_blank>Email List</a> -------</td></tr>"
	Do Until rse.EOF
		If cnt = 7 Then
			Response.Write "</tr><tr>"
			cnt = 0
		End If
		Response.Write "<td><input type=checkbox checked name=email" & rse("ListID") & ">" & rse("Name") & "</td>"
		cnt = cnt + 1
		rse.MoveNext
	Loop
	Response.Write "</table><br><br>"&emailBody("")
End If
%>
</form></body></html>
<%
Function emailBody(action)
	htm = "<div bgcolor=white style='font:10pt Arial'>"&rsw("Organ")&" Tx "&rst("TxDate")&_
	"<br><br><u><b>RECIPIENT:</b></u>"&_
	"<br>"&rsd("FirstName")&" "&rsd("LastName")&_
	"<br>"&MRN
	If Len(rsp("cmHeight")) > 0 Then htm = htm + "<br>Ht: "&round(rsp("cmHeight"),2)&" cm"
	If Len(rsp("IdealBodyWeight")) > 0 Then htm = htm + "<br>IBW: "&round(rsp("IdealBodyWeight"),2)&" kg"
	If Len(rsp("KgWeight")) > 0 Then htm = htm + "<br>ABW: "&round(rsp("KgWeight"),2)&" kg"
	htm = htm + "<br>ABO: "&rsp("ABO")&_
	"<br>CMV: "&getLabCMV(MRN,Request("ID"),conn_mindu,conn_mindh,conn_max)&_
	"<br>EBV: "&getLab(MRN,Request("ID"),"EBVIGG","71",conn_mindu,conn_mindh,conn_max)&_
	"<br><br><u><b>DONOR:</b></u>"&_
	"<br>UNOS Donor ID: "&rst("LCadaverUNOSID")&_
	"<br>UNOS Match ID: "&rst("UNOSMatchID")&_
	"<br>ABO: "&rst("LABO")&_
	"<br>CMV: "&rst("LCMV")&_
	"<br>EBV: "&rst("LEBV")&_
	"<br>OPO: "&rst("LOPO")
	If rst("LHighRiskDonorViral") = "Yes" Then htm = htm + "<br>**PHS at Risk Donor**"

	htm = htm + "<br><br><u><b>PROCUREMENT:</b></u>"
	If Not rsr.EOF Then htm = htm + "<br>"&rsr("EmployFName")&" "&rsr("EmployLName")&", "&rsr("Prefixe")
	If Not rsr1.EOF Then htm = htm + "<br>"&rsr1("EmployFName")&" "&rsr1("EmployLName")&", "&rsr1("Prefixe")
	If Not rsn.EOF Then htm = htm + "<br>"&rsn("EmployFName")&" "&rsn("EmployLName")&", "&rsn("Prefixe")
	If Not rsn1.EOF Then htm = htm + "<br>"&rsn1("EmployFName")&" "&rsn1("EmployLName")&", "&rsn1("Prefixe")
	If Not rss.EOF Then htm = htm + "<br><br><u><b>IMPLANT:</b></u><br>"&rss("FullName")&", MD"
	If Not rsa.EOF Then htm = htm + "<br><br><u><b>OUTPATIENT ATTENDING CARDIOLOGIST:</b></u>"
	Do Until rsa.EOF
		htm = htm + "<br>" & rsa("FName") & " " & rsa("LName") & ", " & rsa("Prefixe")
		rsa.MoveNext
	Loop
	htm = htm + "<br><br><u><b>DONOR SEROLOGIES:</b></u>"&_
	"<br>CMV: "&rst("LCMV")&_
	"<br>EBV: "&rst("LEBV")&_
	"<br>Hep C Antibody: "&rst("LHCV")&_
	"<br>Hep C NAT: "&rst("LHCVNAT")&_
	"<br>HIV: "&rst("HIV")&_
	"<br>HIV NAT: "&rst("LHIVNAT")&_
	"<br>Hep B core antibody: "&rst("LHBcAbV")&_
	"<br>Hep B surface antigen: "&rst("LHBsAgV")&_
	"<br>Hep B surface antibody: "&rst("LHBsAbV")&_
	"<br>Toxoplasma: "&rst("Toxoplasma")&"<br><br>"
	If Len(action) = 0 Then
		htm = htm + "<textarea style='font:10pt Arial' rows=4 cols=100 name=body1>Thank you,"&vbcrlf&rsu("EmployFName")&"</textarea>"
	Else
		htm = htm + Replace(Request("body1"),vbcrlf,"<br>")
	End If
	htm = htm + "</div>"
	emailBody = htm
End Function
rsu.Close
Set rsu = Nothing
rse.Close
Set rse = Nothing
rsd.Close
Set rsd = Nothing
rsw.Close
Set rsw = Nothing
rsp.Close
Set rsp = Nothing
rst.Close
Set rst = Nothing
rss.Close
Set rss = Nothing
rsr.Close
Set rsr = Nothing
rsr1.Close
Set rsr1 = Nothing
rsn.Close
Set rsn = Nothing
rsn1.Close
Set rsn1 = Nothing
rsa.Close
Set rsa = Nothing
conn_mindu.Close
Set conn_mindu = Nothing
conn_mindh.Close
Set conn_mindh = Nothing
conn_max.Close
Set conn_max = Nothing
%>