<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Tx Notification</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,conn_mindu,conn_mindh,rsu,rse,rsd,rsrp,rsw,rsp,rst,rss,rsa,rsr,rsr1,rsn,rsn1
Dim MRN,lungType,lab,pcnt,cnt,htm,msg,action,emails,emailMsg,result
action = Request("action")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")

Set rsu = conn_max.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '"&Session("user_id")&"'")
Set rse = conn_max.Execute("SELECT * FROM LungEmailList WHERE List = 'Tx' ORDER BY Name")
Set rsd = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
Set rsrp = conn_max.Execute("SELECT Name=b.FName+' '+b.LName FROM Providers a,Physicians b" & _
" WHERE a.PatientID = " & Request("ID") & _
" AND a.Inactive = 0" & _
" AND a.Referring = 1" & _
" AND a.PhysicianID = b.PhysicianID")
Set rsw = conn_max.Execute("SELECT * FROM WorkupLung WHERE ReferralID = " & Request("Referral"))
Set rsp = conn_max.Execute("SELECT * FROM PreTxLungClinical WHERE ReferralID = " & Request("Referral"))
Set rst = conn_max.Execute("SELECT * FROM LungTransplants WHERE ReferralID = " & Request("Referral"))
Set rss = conn_max.Execute("SELECT * FROM LungAttendings WHERE UPIN = '" & rst("Surgeon1ID") & "'")
Set rsa = conn_max.Execute("SELECT * FROM LungAttendings WHERE UPIN in ('" & rst("Surgeon2ID") & "','" & rst("Surgeon2ID2") & "','" & rst("Surgeon2ID3") & "') ORDER BY Name")
Set rsr = conn_max.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" & rst("ProcSurg") & "'")
Set rsr1 = conn_max.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" & rst("ProcSurg1") & "'")
Set rsn = conn_max.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" & rst("ProcNurse") & "'")
Set rsn1 = conn_max.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" & rst("ProcNurse1") & "'")
MRN = "U"+Replace(rsd("HospitalNum"),"-","")

If action = "Preview Email" Then
	Do Until rse.EOF
		If Request("email"&rse("ListID")) = "on" Then
			If Len(emails) > 0 Then emails = emails & "; "
			emails = emails & rse("Email")
		End If
		rse.MoveNext
	Loop
	emailMsg = emailBody("Preview Email")
	Response.Write "<form action=emailTxNotif.asp?ID="&Request("ID")&"&Referral="&Request("Referral")&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>" & getSubject() & "</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""" & Replace(emailMsg,Chr(34),"'") & """><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu",rsw("Organ")&" Tx "&rst("TxDate"),Request("emailMsg")
	If rsw("Via") = "VA" Then
	  	htm = "<html><body bgcolor=white style='font:10pt Arial'>"&_
	  	"VA "&rsw("Organ")&" Transplant Recipient: "&rsd("FirstName")&" "&rsd("LastName")&" "&MRN&_
	    "<br><br>Coordinate discharge planning to the VA with Naomi Weatherford:"&_
	    "<li>Office: 206-277-4213"&_
	    "<li>Cell: 206-498-5988"&_
	    "<li>Fax: 206-764-2659"&_
	    "<li>Email: naomi.weatherford@va.gov"&_
	    "<br><br>Patient MUST be provided with a MICROSPIROMETER upon discharge to the VA."&_
	    "</body></html>"
	    sendMail Session("user_id")&"@uw.edu","christabel.muwanguzi@va.gov,wagnera@uw.edu,franzc3@uw.edu,kdegroot@uw.edu,khammar@uw.edu,lb4@uw.edu,khenry@uw.edu,edlease@uw.edu,uwlungtx@uw.edu,khoffman@uw.edu,birvine@u.washington.edu,gipson@uw.edu,naomi.weatherford@va.gov",Session("user_id")&"@uw.edu","VA "&rsw("Organ")&" Transplant Recipient "&rst("TxDate"),htm
	End If
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
Else
    LogAccess "lung",Request("ID")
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
	htm = "<div bgcolor=white style='font:10pt Arial'>"&getSubject()&_
	"<br><br><u><b>RECIPIENT:</b></u>"&_
	"<br>"&rsd("FirstName")&" "&rsd("LastName")&_
	"<br>"&MRN&_
	"<br>Pulmonologist: "
	Do Until rsrp.EOF
	    If pcnt > 0 Then htm = htm + ", "
		htm = htm + "Dr. "&rsrp("Name")
		pcnt = pcnt + 1
		rsrp.MoveNext
	Loop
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
	If rst("LHighRiskDonorViral") = "Yes" Then htm = htm + "<br>**CDC INCREASED RISK DONOR**"

	htm = htm + "<br><br><u><b>PROCUREMENT:</b></u>"
	If Not rsr.EOF Then htm = htm + "<br>"&rsr("EmployFName")&" "&rsr("EmployLName")&", "&rsr("Prefixe")
	If Not rsr1.EOF Then htm = htm + "<br>"&rsr1("EmployFName")&" "&rsr1("EmployLName")&", "&rsr1("Prefixe")
	If Not rsn.EOF Then htm = htm + "<br>"&rsn("EmployFName")&" "&rsn("EmployLName")&", "&rsn("Prefixe")
	If Not rsn1.EOF Then htm = htm + "<br>"&rsn1("EmployFName")&" "&rsn1("EmployLName")&", "&rsn1("Prefixe")
	If Not rss.EOF Then
		htm = htm + "<br><br><u><b>IMPLANT:</b></u><br>"&rss("FullName")&", MD"
		Do Until rsa.EOF
			htm = htm + "<br>"&rsa("FullName")&", MD"
			rsa.MoveNext
		Loop
	End If
	htm = htm + "<br><br><u><b>DONOR SEROLOGIES:</b></u>"&_
	"<br>CMV: "&rst("LCMV")&_
	"<br>EBV: "&rst("LEBV")&_
	"<br>Hep C: "&rst("LHCV")&_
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

Function getSubject()
	If rst("LungType") = "Bilateral Cadaveric" Then
		lungType = "Bilateral"
	ElseIf rst("LungType") = "Right Cadaveric" Then
		lungType = "Single Right"
	ElseIf rst("LungType") = "Left Cadaveric" Then
		lungType = "Single Left"
	End If
	getSubject = lungType&" "&rsw("Organ")&" Tx "&rst("TxDate")
End Function

rsu.Close
Set rsu = Nothing
rse.Close
Set rse = Nothing
rsd.Close
Set rsd = Nothing
rsrp.Close
Set rsrp = Nothing
rsw.Close
Set rsw = Nothing
rsp.Close
Set rsp = Nothing
rst.Close
Set rst = Nothing
rss.Close
Set rss = Nothing
rsa.Close
Set rsa = Nothing
rsr.Close
Set rsr = Nothing
rsr1.Close
Set rsr1 = Nothing
rsn.Close
Set rsn = Nothing
rsn1.Close
Set rsn1 = Nothing
conn_mindu.Close
Set conn_mindu = Nothing
conn_mindh.Close
Set conn_mindh = Nothing
conn_max.Close
Set conn_max = Nothing
%>