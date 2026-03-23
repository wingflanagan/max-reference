<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
If Len(Request("appt")) = 0 Then
	Response.Write "<font color=red><b>Must select appointment(s)."
	Response.End
End If
Dim conn_max,conn_mind,rsPat,ttl,rsAppt,apptDt,pApptDt,apptTm,apptDesc,apptTable,rs,clinic,prov_cd,updBy,updDt,cnt
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
apptTable = "##appt_"&Session("user_id")&"_"&DatePart("h",Now())&"_"&DatePart("n",Now())&"_"&DatePart("s",Now())
conn_max.Execute("CREATE TABLE " & apptTable & " (appt_start_dttm datetime,appt_poc varchar(10),code_descr varchar(50),prov_cd int,fname varchar(50),lname varchar(50))")

If validDttm(Request("cxDt")) Then conn_max.Execute("INSERT INTO " & apptTable & " VALUES ('" & Request("cxDt") & "','cx','Chest X-Ray',0,null,null)")
If validDttm(Request("ekgDt")) Then conn_max.Execute("INSERT INTO " & apptTable & " VALUES ('" & Request("ekgDt") & "','ekg','EKG',0,null,null)")
If validDttm(Request("lab1Dt")) Then conn_max.Execute("INSERT INTO " & apptTable & " VALUES ('" & Request("lab1Dt") & "','lab','Lab Draw',0,null,null)")
If validDttm(Request("lab2Dt")) Then conn_max.Execute("INSERT INTO " & apptTable & " VALUES ('" & Request("lab2Dt") & "','lab','Lab Draw',0,null,null)")
If validDttm(Request("txcDt")) Then conn_max.Execute("INSERT INTO " & apptTable & " VALUES ('" & Request("txcDt") & "','txc','Transplant Class',0,null,null)")

Set rs = conn_mind.Execute("SELECT distinct a.appt_start_dttm,a.appt_poc,d.code_descr,prov_cd=isnull(pe.prov_cd,0),pm.fname,pm.lname" & _
" FROM appt_sch a" & _
" LEFT JOIN appt_res ar on a.appt_sch_seq = ar.appt_sch_seq and ar.res_seg_type = 'AIP'" & _
" LEFT JOIN prov_alias_id pe on ar.res_id = pe.id_value AND pe.id_cd = 'EPIC_ID' AND isnull(pe.deleted_flag,'N') = 'N'" & _
" LEFT JOIN provider_master pm on pe.prov_cd = pm.prov_cd" & _
",dd_code d" & _
" WHERE a.pat_no = '" & Request("MRN") & "'" & _
" AND a.appt_sch_seq in (" & Request("appt") & ")" & _
" AND a.appt_poc = d.code_value" & _
" AND d.attr_name = 'CAD-PV1-3.1'")
Do While Not rs.EOF
    conn_max.Execute("INSERT INTO " & apptTable & " VALUES ('" & rs("appt_start_dttm") & "','" & rs("appt_poc") & "','" & rs("code_descr") & "'," & rs("prov_cd") & ",'" & rs("fname") & "','" & rs("lname") & "')")
	rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_mind.Close
Set conn_mind = Nothing
Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
If rsPat("Gender") = "F" Then
	ttl = "Ms."
Else
	ttl = "Mr."
End If
%>
<form action="LetterPreTxAppts.asp?ID=<%=Request("ID")%>&fupId=<%=Request("fupId")%>" method=post>
<input type=hidden name=MRN value="<%=Request("MRN")%>">
<input type=hidden name=cxDt value="<%=Request("cxDt")%>">
<input type=hidden name=ekgDt value="<%=Request("ekgDt")%>">
<input type=hidden name=lab1Dt value="<%=Request("lab1Dt")%>">
<input type=hidden name=lab2Dt value="<%=Request("lab2Dt")%>">
<input type=hidden name=txcDt value="<%=Request("txcDt")%>">
<input type=hidden name=appt value="<%=Request("appt")%>">
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><p/>"%>
<table style='font:10pt Arial' cellpadding=1 cellspacing=0>
<tr valign=top><td width='60%'><%=FormatDateTime(Date,1)%></td><td width='40%'><img src="UWMedicine.gif"></td></tr>
<tr valign=top><td><b>RE: Appointment Reminder</td><td><b>University of Washington Medical Center</b>
<br>Pre Lung Transplant Program
<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195
<br>Phone: 206-598-5277<br>Fax: 206-598-3425</td></tr></table>
<br><%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%>
<br><%=rsPat("Address")%>&nbsp;<%=rsPat("Address2")%>
<br><%=rsPat("City")%>, <%=rsPat("State")%>&nbsp;<%=rsPat("Zip")%>&nbsp;<%=rsPat("Zipext")%>
<p/>Dear <%=ttl%>&nbsp;<%=rsPat("LastName")%>,
<p/>We are writing to provide you a summary of your upcoming appointments at the University of Washington Medical Center (UWMC).  Please see your schedule below:
<table style='font:10pt Arial' cellpadding=1 cellspacing=0>
<%Set rsAppt = conn_max.Execute("SELECT * FROM " & apptTable & " ORDER BY appt_start_dttm")
Do While Not rsAppt.EOF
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
<%If Request("btnSubmit") <> "Print Preview" Then%>
	<textarea style='font:10pt Arial' rows=5 cols=97 name=bDraw>Blood Draw:

Before you leave the hospital today, be sure to go to the lab (3rd floor, near the Cascade elevators)  to have a blood draw. This is a walk-in appointment, so you may go at any time in between appointments, as your schedule allows.</textarea>
<%Else
	Response.Write "<b>"&Replace(Request("bDraw"),vbcrlf,"<br>")&"</b>"
End If%>
<p/>** Please be sure to arrive <b>15 minutes prior</b> to your appointment times to allow for check-in. **
<br>** Bring your full <b>medication list</b> so that you can update your list during your appointment. **
<p/>Please feel free to contact us at <b>206-598-5277</b> if you have any questions or if you need to make any changes to your appointments.  We look forward to seeing you at your upcoming visit.
<p/>Sincerely,
<p/>Lung Transplant Team
</form></body></html>
<%
rsPat.Close
Set rsPat = Nothing
rsAppt.Close
Set rsAppt = Nothing
conn_max.Close
Set conn_max = Nothing
Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function

Function validDttm(dttm)
  If Len(Trim(dttm)) > 0 Then
	If Len(dttm) < 8 Then
		Response.Write "<font color=red><b>Invalid Date: " & dttm
		Response.End
	End If
  	On Error Resume Next
  	dttm = CDate(dttm)
  	If Err.Number <> 0 Then
    	Response.Write "<font color=red><b>Invalid Date/Time: " & dttm
    	Response.End
  	End If
  	On Error Goto 0
    validDttm = "True"
  End If
End Function
%>