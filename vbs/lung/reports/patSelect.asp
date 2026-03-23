<%Option Explicit%>
<html>
<head>
<title>MAX-Lung Patient Letters</title>
</head>
<body bgcolor=white>
<%
Dim patientId,fupId,conn_max,conn_mind,rsPat,rsProv,rsAppt,MRN,appts,prov
patientId = Request("ID")
fupId = Request("fupId")
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")

Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
MRN = "U"&Replace(rsPat("HospitalNum"),"-","")
If Len(Request("fupId")) > 0 Then
	Set rsProv = conn_max.Execute("SELECT DISTINCT p.*" & _
	" FROM LungPreTxAppt a,LungAdditionalStudies s,Physicians p" & _
	" WHERE a.FupID = " & Request("fupId") & _
	" AND a.ApptType = 'Local Studies'" & _
	" AND a.StudyID = s.StudyID" & _
	" AND s.LocalProvID = p.PhysicianID" & _
	" ORDER BY p.LName,p.FName")
Else
	Set rsProv = conn_max.Execute("EXEC qProviders @ID = " & patientId)
End If
Set rsAppt = conn_mind.Execute("SELECT distinct a.appt_sch_seq,a.appt_start_dttm,d.code_descr,pm.fname,pm.lname" & _
" FROM appt_sch a" & _
" LEFT JOIN appt_res ar on a.appt_sch_seq = ar.appt_sch_seq and ar.res_seg_type = 'AIP'" & _
" LEFT JOIN prov_alias_id pe on ar.res_id = pe.id_value AND pe.id_cd = 'EPIC_ID' AND isnull(pe.deleted_flag,'N') = 'N'" & _
" LEFT JOIN provider_master pm on pe.prov_cd = pm.prov_cd" & _
",dd_code d" & _
" WHERE a.pat_no = 'U" & Replace(rsPat("HospitalNum"),"-","") & "'" & _
" AND a.appt_poc = d.code_value" & _
" AND d.attr_name = 'CAD-PV1-3.1'" & _
" AND a.rev_status = 'A'" & _
" AND a.appt_status = 'SCH'" & _
" AND a.appt_start_dttm >= '" & Now() & "'" & _
" ORDER BY a.appt_start_dttm")
Do While Not rsAppt.EOF
	appts = appts + 1
	rsAppt.MoveNext
Loop
If appts > 0 Then rsAppt.MoveFirst
%>
<table width=800 border=0 cellpadding=2 cellspacing=0 style="font:11pt Arial;color:purple">
<tr><td><b><%=rsPat("LastName")%>, <%=rsPat("FirstName")%>&nbsp;<%=rsPat("MiddleName")%>&nbsp;&nbsp;<%=MRN%></td>
<td><b><%=rsPat("PatientType")%></td>
<td align=right><b>DOB <%=rsPat("DOB")%></td></tr>
<tr><td colspan=3><hr noshade size=1></td></tr>
</table>
<table width=800 border=0 cellpadding=2 cellspacing=0 style="font:9pt Arial">
<%If Len(Request("apptId")) = 0 Then%>
  <tr>
  <form target=_blank action="LetterStudiesCover.asp?ID=<%=patientId%>&fupId=<%=fupId%>" method=post>
  <td><b>Local Studies Cover</td>
  <td>Provider:<select name=prov>
  <%Do While Not rsProv.EOF%>
      <option value="<%=rsProv("PhysicianID")%>"><%=rsProv("LName")%>, <%=rsProv("FName")%></option>
  	<%rsProv.MoveNext
  Loop%>
  </select></td>
  <td align=right><input type=submit value=View></td></form></tr>
  <tr><td colspan=3><hr></td></tr>
  <tr>
  <form target=_blank action="/vbs/reports/correspondenceCoverSheet.asp?app=lung&ID=<%=patientId%>" method=post>
  <td colspan=2><b>Outside Correspondence Cover</td>
  <td align=right><input type=submit value=View></td></form></tr>
  <tr><td colspan=3><hr></td></tr>
  <tr>
  <form target=_blank action="mdLetter.asp?ID=<%=patientId%>" method=post>
  <td><b>MD Letter</td>
  <td>Type:<select name=type>
  <option>Cancel
  <option>Work
  </select></td>
  <td align=right><input type=submit value=View></td></form></tr>
  <tr><td colspan=3><hr></td></tr>
  <tr>
  <form target=_blank action="caregiverExceptionLetter.asp?ID=<%=patientId%>" method=post>
  <td colspan=2><b>Caregiver Exception Letter</td>
  <td align=right><input type=submit value=View></td></form></tr>
  <tr><td colspan=3><hr></td></tr>
  <tr valign=top>
  <form target=_blank action="LetterPreTxAppts.asp?ID=<%=patientId%>&fupId=<%=fupId%>" method=post>
  <input type=hidden name=MRN value=<%=MRN%>>
  <td><b>Pre-Tx Workup Appts Letter</td>
  <td>Date/Time
  <br><input type=text name=cxDt size=20 style='font:9pt Arial'> Chest X-Ray
  <br><input type=text name=ekgDt size=20 style='font:9pt Arial'> EKG
  <br><input type=text name=lab1Dt size=20 style='font:9pt Arial'> Lab Draw
  <br><input type=text name=lab2Dt size=20 style='font:9pt Arial'> Lab Draw
  <br><input type=text name=txcDt size=20 style='font:9pt Arial'> Tx Class
  <br><select name=appt size=<%=appts%> multiple style="font:9pt Arial">
  <%If rsAppt.EOF Then Response.Write "<option value=''>(no future appointments)</option>"
  Do While Not rsAppt.EOF
  	If Len(rsAppt("lname")) > 0 Then
  		prov = " with "&rsAppt("fname")&" "&rsAppt("lname")
  	Else
  		prov = ""
  	End If%>
      <option value="<%=rsAppt("appt_sch_seq")%>"><%=rsAppt("appt_start_dttm")%> at <%=rsAppt("code_descr")%><%=prov%></option>
  	<%rsAppt.MoveNext
  Loop%>
  </select><br><font color=purple>(To select multiple appts, hold down 'Ctrl' and click each.)</td>
  <td align=right><input type=submit value=View></td></form></tr>
  <tr><td colspan=3><hr></td></tr>
<%End If%>
<tr valign=top>
<form target=_blank action="LetterPostTxAppts.asp?ID=<%=patientId%>&fupId=<%=fupId%>" method=post>
<td><b>Post-Tx Appts Letter</td>
<td><select name=appt size=<%=appts%> multiple style="font:9pt Arial">
<%
If appts > 0 Then rsAppt.MoveFirst
If rsAppt.EOF Then Response.Write "<option value=''>(no future appointments)</option>"
Do While Not rsAppt.EOF
	If Len(rsAppt("lname")) > 0 Then
		prov = " with "&rsAppt("fname")&" "&rsAppt("lname")
	Else
		prov = ""
	End If%>
    <option value="<%=rsAppt("appt_sch_seq")%>"><%=rsAppt("appt_start_dttm")%> at <%=rsAppt("code_descr")%><%=prov%></option>
	<%rsAppt.MoveNext
Loop%>
</select><br><font color=purple>(To select multiple appts, hold down 'Ctrl' and click each.)</td>
<td align=right><input type=submit value=View></td></form></tr>
<tr><td colspan=3><hr></td></tr>
</table>
</body>
</html>
<%
rsPat.Close
Set rsPat = Nothing
rsProv.Close
Set rsProv = Nothing
rsAppt.Close
Set rsAppt = Nothing
conn_max.Close
Set conn_max = Nothing
conn_mind.Close
Set conn_mind = Nothing
%>