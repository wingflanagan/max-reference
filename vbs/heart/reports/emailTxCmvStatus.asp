<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><title>Heart Transplant Early Alert</title><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,conn_mindu,conn_mindh,rse,rsm,rsc,cnt,htm,msg,ID,action,emails,emailMsg

Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function

ID = Request("ID")
action = Request("action")

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")

Set rse = conn_max.Execute("SELECT EmployeeID FROM HeartEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
Set rsm = conn_max.Execute("SELECT * FROM HeartEmailList WHERE List = 'TxEarlyAlert' ORDER BY Name")
Set rsc = conn_max.Execute("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),d.LastName,d.FirstName,p.IdealBodyWeight,p.cmHeight" & _
" FROM PatientDemographic d,WorkupHeart w,PreTxHeartClinical p" & _
" WHERE d.PatientID = " & Request("ID") & _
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
	Response.Write "<form action=emailTxCmvStatus.asp?ID="&ID&" method=post>"&_
	"<input type=submit name=action value='Send Email'><br><br>"&_
	"<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"&_
	"<tr valign=top><td><b>To:</td><td width=800>" & emails & "</td></tr>"&_
	"<tr><td><b>Subject:</td><td>Heart Transplant Donor/Recipient Vital Information</td></tr></table>"&_
	"<input type=hidden name=emails value='" & emails & "'><input type=hidden name=emailMsg value=""" & Replace(emailMsg,Chr(34),"''") & """><br>"&_
	emailMsg
ElseIf action = "Send Email" Then
	sendMail Session("user_id")&"@uw.edu",Request("emails"),Session("user_id")&"@uw.edu","Heart Transplant Donor/Recipient Vital Information",Request("emailMsg")
	Response.Write "<p><font color=purple><b>Email sent and you CCed!</b></font></p>"
	msg = Replace(Request("emailMsg"),"<div bgcolor=white style='font:10pt Arial'>","")
	msg = Replace(msg,"<br>",vbcrlf)
	msg = Replace(msg,"</div>","")
	conn_max.Execute("INSERT INTO HeartCommunication (PatientID,ComDate,EmployeeID,Type,Message,CreationDate,EmailTo,Subject)" & _
	" VALUES (" & ID & ",'" & Now() & "'," & rse("EmployeeID") & ",'Email message','" & sqlStr(msg) & "','" & Now() & "','" & Request("emails") & "','Heart Transplant Donor/Recipient Vital Information')")
Else
    LogAccess "heart",""
	Response.Write "<form action=emailTxCmvStatus.asp?ID="&ID&" method=post>"&_
	"<input type=submit name=action value='Preview Email'>"&_
	"<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"&_
	"<tr><td colspan=7 align=center>------- <a href=emailListUpd.asp?list=TxEarlyAlert target=_blank>Email List</a> -------</td></tr>"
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
	htm = "<div bgcolor=white style='font:10pt Arial'>" & _
	"<p><b>" & rsc("LastName") & ", " & rsc("FirstName") & " " & rsc("MRN") & _
	"<br>Donor/Recipient Vital Information</b></p>" & _
	"Donor UNOS ID: "
	If Len(action) > 0 Then
		htm = htm & Request("donorUnosID")
	Else
		htm = htm & "<input type=text name=donorUnosID size=10>"
	End If
	htm = htm & "<br>Donor CMV Status: "
	If Len(action) > 0 Then
		htm = htm & Request("donorCmv")
	Else
		htm = htm & "<input type=radio name=donorCmv value=Positive>Positive " & _
		"<input type=radio name=donorCmv value=Negative>Negative " & _
		"<input type=radio name=donorCmv value=Unknown>Unknown"
	End If
	htm = htm & "<br>Recipient CMV Status: " & getCmv(rsc("MRN"),Request("ID")) & _
	"<br>Donor EBV Status: "
	If Len(action) > 0 Then
		htm = htm & Request("donorEbv")
	Else
		htm = htm & "<input type=radio name=donorEbv value=Positive>Positive " & _
		"<input type=radio name=donorEbv value=Negative>Negative " & _
		"<input type=radio name=donorEbv value=Unknown>Unknown"
	End If
	htm = htm & "<br>Recipient EBV Status: " & getLab(rsc("MRN"),Request("ID"),"EBVIGG","71") & _
	"<br>Ideal Body Weight: "
	If Len(rsc("IdealBodyWeight")) > 0 Then
		htm = htm & Round(rsc("IdealBodyWeight"),2) & " kg"
	Else
		htm = htm & "Unknown"
	End If
	htm = htm & "<br>Height: "
	If Len(rsc("cmHeight")) > 0 Then
		htm = htm & Round(rsc("cmHeight"),2) & " cm"
	Else
		htm = htm & "Unknown"
	End If
	htm = htm & "<br>PHS at Risk Donor: "
	If Len(action) > 0 Then
		htm = htm & Request("donorHr")
	Else
		htm = htm & "<input type=radio name=donorHr value=Yes>Yes " & _
		"<input type=radio name=donorHr value=No>No " & _
		"<input type=radio name=donorHr value=Unknown>Unknown"
	End If
	If Len(action) > 0 Then
	  	htm = htm & "<p/>" & Replace(Request("comment"),vbcrlf,"<br>")
	Else
		htm = htm & "<p/><textarea style='font:10pt Arial' rows=4 cols=60 name=comment></textarea>"
	End If
	htm = htm & "</div>"
	emailBody = htm
End Function

Function getCmv(MRN,patientId)
	dim cmvGr,cmvRes
	cmvGr = getLab(MRN,patientId,"CMVGR","164")
	cmvRes = getLab(MRN,patientId,"CMVRES","59")
	If InStr(LCase(cmvGR),"pos") > 0 Then
		getCmv = cmvGr
	ElseIf InStr(LCase(cmvRes),"pos") > 0 Then
		getCmv = cmvRes
	Else
		getCmv = getLab(MRN,patientId,"CMVGR,CMVRES","164,59")
	End If
End Function

Function getLab(MRN,patientId,mcode,labnum)
  Dim resultu,resulth,resulte,result,sql,labuDt,labhDt,labeDt,labDt,rs
  resultu = ""
  resulth = ""
  resulte = ""
  labuDt = "1/1/1900"
  labhDt = labuDt
  labeDt = labuDt

  sql = "SELECT DISTINCT b.collect_dttm,r.result,result_txt=trim(t.lab_result_txt)" & _
  " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r left join lab_result_txt t" & _
  " ON r.pat_no = t.pat_no" & _
  " AND r.lab_result_seq = t.lab_result_seq" & _
  " AND t.lab_result_txt_order = 0" & _
  " AND t.note_no = 0," & _
  " mcode m" & _
  " WHERE i1.id = '" & MRN & "'" & _
  " AND i1.ent_id = i2.ent_id" & _
  " AND i2.id = b.pat_no" & _
  " AND b.result_status = 'F'" & _
  " AND b.pat_no = r.pat_no" & _
  " AND b.lab_batt_seq = r.lab_batt_seq" & _
  " AND r.test_mcode_seq = m.mcode_seq" & _
  " AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
  " ORDER BY b.collect_dttm desc"
  Set rs = conn_mindu.Execute(sql)
  If Not rs.EOF Then
    labuDt = rs("collect_dttm")
    If Len(rs("result")) > 0 Then
      resultu = rs("result")
    Else
      resultu = rs("result_txt")
    End If
  End If
  rs.Close
  Set rs = Nothing

  Set rs = conn_mindh.Execute(sql)
  If Not rs.EOF Then
    labhDt = rs("collect_dttm")
    If Len(rs("result")) > 0 Then
      resulth = rs("result")
    Else
      resulth = rs("result_txt")
    End If
  End If
  rs.Close
  Set rs = Nothing

  Set rs = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
  " FROM LabValues" & _
  " WHERE PatientID = " & patientId & _
  " AND LabNum in (" & labnum & ")" & _
  " AND Len(LabValue) > 0" & _
  " ORDER BY LabDate desc")
  If Not rs.EOF Then
    labeDt = rs("LabDate")
    resulte = rs("LabValue")
  End If
  rs.Close
  Set rs = Nothing

  If CDate(labuDt) > CDate(labhDt) And CDate(labuDt) > CDate(labeDt) Then
    labDt = labuDt
    result = resultu
  ElseIf CDate(labhDt) > CDate(labuDt) And CDate(labhDt) > CDate(labeDt) Then
    labDt = labhDt
    result = resulth
  Else
    labDt = labeDt
    result = resulte
  End If
  If Len(result) > 0 Then getLab = result & " on " & labDt
End Function
rse.Close
Set rse = Nothing
rsm.Close
Set rsm = Nothing
rsc.Close
Set rsc = Nothing
conn_max.Close
Set conn_max = Nothing
conn_mindu.Close
Set conn_mindu = Nothing
conn_mindh.Close
Set conn_mindh = Nothing
%>