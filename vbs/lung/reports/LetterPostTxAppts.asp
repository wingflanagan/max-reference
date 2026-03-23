<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,conn_mind,rsPat,rsAppt,ttl,apptDt,pApptDt,apptTm,rs,apptDesc,clinic,prov_cd,updBy,updDt,cnt
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
If Len(Request("appt")) = 0 Then
	Response.Write "<font color=red><b>Must select appointment(s)."
	Response.End
End If
Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
Set rsAppt = conn_mind.Execute("SELECT distinct a.appt_start_dttm,a.appt_poc,d.code_descr,prov_cd=isnull(pe.prov_cd,0),pm.fname,pm.lname" & _
" FROM appt_sch a" & _
" LEFT JOIN appt_res ar on a.appt_sch_seq = ar.appt_sch_seq and ar.res_seg_type = 'AIP'" & _
" LEFT JOIN prov_alias_id pe on ar.res_id = pe.id_value AND pe.id_cd = 'EPIC_ID' AND isnull(pe.deleted_flag,'N') = 'N'" & _
" LEFT JOIN provider_master pm on pe.prov_cd = pm.prov_cd" & _
",dd_code d" & _
" WHERE a.pat_no = 'U" & Replace(rsPat("HospitalNum"),"-","") & "'" & _
" AND a.appt_sch_seq in (" & Request("appt") & ")" & _
" AND a.appt_poc = d.code_value" & _
" AND d.attr_name = 'CAD-PV1-3.1'" & _
" ORDER BY a.appt_start_dttm")
If rsPat("Gender") = "F" Then
	ttl = "Ms."
Else
	ttl = "Mr."
End If
%>
<form action="LetterPostTxAppts.asp?ID=<%=Request("ID")%>&fupId=<%=Request("fupId")%>" method=post>
<input type=hidden name=appt value="<%=Request("appt")%>">
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><p/>"%>
<table style='font:10pt Arial' cellpadding=1 cellspacing=0>
<tr valign=top><td width='60%'><%=FormatDateTime(Date,1)%></td><td width='40%'><img src="UWMedicine.gif"></td></tr>
<tr valign=top><td><b>RE: Appointment Reminder</td><td><b>University of Washington Medical Center</b>
<br>Lung Transplant Program
<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195</td></tr></table>
<br><%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%>
<br><%=rsPat("Address")%>&nbsp;<%=rsPat("Address2")%>
<br><%=rsPat("City")%>, <%=rsPat("State")%>&nbsp;<%=rsPat("Zip")%>&nbsp;<%=rsPat("Zipext")%>
<p/>Dear <%=ttl%>&nbsp;<%=rsPat("LastName")%>,
<p/>We are looking forward to seeing you for your next clinic visit. Please complete the following tests BEFORE your appointment with your pulmonologist (lung doctor):<p/><b>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<textarea style='font:10pt Arial' rows=5 cols=80 name=tests>Lab Draw ('timed' blood draw) - Outpatient Lab, 3rd Floor"&vbcrlf&vbcrlf&"Chest X-ray - Radiology, 2nd Floor, Pacific Tower</textarea>"
Else
	Response.Write Replace(Request("tests"),vbcrlf,"<br>")
End If
If Not rsAppt.EOF Then Response.Write "<p/><u>Date & Time</u>"%>
</b><table style='font:10pt Arial' cellpadding=1 cellspacing=0>
<%Do While Not rsAppt.EOF
	apptDt = FormatDateTime(rsAppt("appt_start_dttm"),1)
	apptTm = Replace(FormatDateTime(rsAppt("appt_start_dttm"),3),":00 "," ")
	If apptDt <> pApptDt Then Response.Write "<tr><td colspan=2>&nbsp;<br><b><u>"&apptDt&"</td></tr>"
	Response.Write "<tr valign=top><td width=70>&nbsp;<br><b>"&apptTm&"</td><td>&nbsp;<br><b>"
	If Request("btnSubmit") <> "Print Preview" Then
		Set rs = conn_max.Execute("SELECT clinic,prov_cd,apptDesc,updBy,updDt=convert(varchar(10),updDt,101)" & _
		" FROM LungApptLtr" & _
		" WHERE clinic like '%|" & rsAppt("appt_poc") & "|%'" & _
		" AND prov_cd in (" & rsAppt("prov_cd") & ",0)" & _
		" ORDER BY prov_cd desc")
		If Not rs.EOF Then
			clinic = rs("clinic")
			prov_cd = rs("prov_cd")
			apptDesc = rs("apptDesc")
			updBy = rs("updBy")
			updDt = rs("updDt")
		Else
			clinic = "|" & rsAppt("appt_poc") & "|"
			prov_cd = rsAppt("prov_cd")
			apptDesc = rsAppt("code_descr")
			If Len(rsAppt("lname")) > 0 Then apptDesc = apptDesc & " with "&rsAppt("fname")&" "&rsAppt("lname")
			updBy = ""
			updDt = ""
		End If
		rs.Close
		Set rs = Nothing
		Response.Write "<textarea style='font:10pt Arial' rows=5 cols=80 name=apptDesc" & cnt & ">" & apptDesc & "</textarea>" & _
		"<input type=hidden name=clinic" & cnt & " value=" & clinic & "><input type=hidden name=prov_cd" & cnt & " value=" & prov_cd & ">" & _
		"<br><input type=checkbox name=saveDesc" & cnt & " value=1></b><font size=1>"
		If Len(updBy) > 0 Then
			Response.Write "Update default by " & updBy & " on " & updDt
		Else
			Response.Write "Save default"
		End If
	Else
		Response.Write Replace(Request("apptDesc"&cnt),vbcrlf,"<br>")
		If Request("saveDesc"&cnt) = 1 Then
			conn_max.Execute("DELETE FROM LungApptLtr" & _
			" WHERE clinic = '" & Request("clinic"&cnt) & "'" & _
			" AND prov_cd = " & Request("prov_cd"&cnt))
			conn_max.Execute("INSERT INTO LungApptLtr (clinic,prov_cd,apptDesc,updBy,updDt)" & _
			" VALUES('" & Request("clinic"&cnt) & "'," & Request("prov_cd"&cnt)) & ",'" & sqlStr(Request("apptDesc"&cnt)) & "','" & Session("user_id") & "',getdate())"
		End If
	End If
	Response.Write "</td></tr>"
	pApptDt = apptDt
	cnt = cnt + 1
	rsAppt.MoveNext
Loop%>
</table><p/>
<b><u>Blood Draw</u></b>
<p/>Your lab work should be completed first - timing is important for the test results to be accurate.
<p/><b>11-12 hours after taking your evening dose of your immunosuppressant medication (tacrolimus, cyclosporine, etc.)
<p/>DO NOT TAKE YOUR MEDICATIONS before you have your blood drawn.</b>
<p/>If necessary, you can take your pain medications.
<p/>Remember to bring your morning medications to take <b>AFTER</b> your blood draw.
<p/>Bring your Patient Handbook (small spiral-bound book) with you to your clinic appointment so we can review your recent Vital Signs.
<p/>If for any reason you are unable to keep your appointment, please <b>call us at least 24 hours before</b> the appointment time at <b>206-598-5668</b>. Thank you!
<p/>Sincerely,
<br>Lung Transplant Team
</form></body></html>
<%
rsPat.Close
Set rsPat = Nothing
rsAppt.Close
Set rsAppt = Nothing
conn_max.Close
Set conn_max = Nothing
conn_mind.Close
Set conn_mind = Nothing
Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
%>