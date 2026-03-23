<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
Dim conn_max,conn_mind,rs,rsm,sqls,sql,sort,unitTable,appt,oddColor,evnColor,bgColor
Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
%>
<html>
<head>
<style type="text/css">
table { page-break-inside:auto }
thead { display:table-header-group }
tr    { page-break-inside:avoid; page-break-after:auto }
</style>
</head>
<body bgcolor=white style='font:10pt Arial'><center>
<b>UWMC Heart Transplant Program<br>First Consent Hep C List</b>
<br><select onchange="location.href=this.options[this.selectedIndex].value;">
<option value="HepConsent.asp?status=Incomplete">Incomplete
<option value="HepConsent.asp?status=Complete"
<%If Request("status") = "Complete" Then
  Response.Write " selected"
  sqls = " AND Len(isnull(p.HepConsent,'')) > 0"
Else
  sqls = " AND Len(isnull(p.HepConsent,'')) = 0"
End If%>
>Complete</select><p/>
<form action="HepConsent.asp?update=1&status=<%=Request("status")%>&sort=<%=Request("sort")%>" method=post>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:9pt Arial'>
<thead>
<tr bgcolor=lightyellow><td align=center><a href="HepConsent.asp?status=<%=Request("status")%>"><b><u>Name</td><td align=center><b>MRN</td><td align=center><b>Status</td>
<td align=center><a href="HepConsent.asp?status=<%=Request("status")%>&sort=isnull(u.unit,'zzzz'),PatientName"><b><u>Unit</td><td align=center><b>Attending</td>
<td align=center><b>Next ID Appt</td><td align=center><b>First Hep C Consent</td><td align=center><b>Comment</td></tr>
</thead>
<%
sql = "SELECT PatientName=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HeartPatientStatus,w.ReferralID,p.HepConsent,p.HepConsentComment,Attending=a.Name" & _
" FROM PatientDemographic d" & _
",WorkupHeart w left join HeartAttendings a ON w.SurgeonUPIN = a.UPIN" & _
",PreTxHeartClinical p" & _
" WHERE d.HeartPatient = 1" & _
" AND (d.HeartPatientStatus like '%Workup in Progress%' OR d.HeartPatientStatus in ('Active - Heart List','Status 7'))" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID AND w1.Status != 'Inactive')" & _
" AND w.ReferralID = p.ReferralID" & sqls
If Request("update") = 1 Then
  Set rs = conn_max.Execute(sql)
  Do While Not rs.EOF
    conn_max.Execute("UPDATE PreTxHeartClinical SET" & _
    " HepConsent = '"&Request("hepConsent"&rs("ReferralID"))&"'" & _
    ",HepConsentComment = '"&sqlStr(Request("hepConsentComment"&rs("ReferralID")))&"'" & _
    " WHERE ReferralID = " & rs("ReferralID"))
    rs.MoveNext
  Loop
  rs.Close
  Set rs = Nothing
End If
unitTable = "##unit_"&Session("user_id")&"_"&DatePart("h",Now())&"_"&DatePart("n",Now())&"_"&DatePart("s",Now())
conn_max.Execute("CREATE TABLE " & unitTable & " (PatientID int,unit varchar(10))")
Set rs = conn_max.Execute(sql)
Do While Not rs.EOF
  Set rsm = conn_mind.Execute("SELECT trim(t.unit_cd)" & _
  " FROM sv_ip i,sv s,transfer t" & _
  " WHERE i.pat_no = '" & rs("MRN") & "'" & _
  " AND isnull(i.disch_dt,'') = ''" & _
  " AND i.pat_no = s.pat_no" & _
  " AND i.sv_seq = s.sv_seq" & _
  " AND s.pat_no = t.pat_no" & _
  " AND s.sv_seq = t.sv_seq" & _
  " AND isnull(t.eff_thru_dttm,'') = ''" & _
  " AND t.last_trans = 'y'")
  If Not rsm.EOF Then conn_max.Execute("INSERT INTO " & unitTable & " VALUES (" & rs("PatientID") & ",'" & rsm(0) & "')")
  rsm.Close
  rs.MoveNext
Loop
rs.Close
conn_max.Execute("CREATE UNIQUE INDEX " & unitTable & "_idx ON " & unitTable & " (PatientID)")
sql = Replace(sql,"a.Name","a.Name,u.unit")
sql = Replace(sql,"Demographic d","Demographic d LEFT JOIN " & unitTable & " u ON d.PatientID = u.PatientID")
If Len(Request("sort")) = 0 Then
  sql = sql & " ORDER BY PatientName"
Else
  sql = sql & " ORDER BY " & Request("sort")
End If
Set rs = conn_max.Execute(sql)
Do While Not rs.EOF
  appt = ""
  Set rsm = conn_mind.Execute("SELECT a.appt_start_dttm" & _
  " FROM appt_sch a,dd_code d" & _
  " WHERE a.pat_no = '" & rs("MRN") & "'" & _
  " AND a.appt_start_dttm > getdate()" & _
  " AND a.rev_status = 'A'" & _
  " AND a.appt_status = 'SCH'" & _
  " AND a.appt_poc = d.code_value" & _
  " AND d.attr_name = 'CAD-PV1-3.1'" & _
  " AND d.code_descr = 'UWMC INFECTIOUS DISEASE'" & _
  " ORDER BY a.appt_start_dttm")
  If Not rsm.EOF Then appt = rsm(0)
  rsm.Close
  Response.Write "<tr valign=top bgcolor=" & bgColor & "><td>" & rs("PatientName") & "</td>" & _
  "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/medHx.asp&Referral=" & rs("ReferralID") & "&ID=" & rs("PatientID") & "&MRN=" & rs("MRN")& ">" & rs("MRN") & "</a></td>" & _
  "<td>" & rs("HeartPatientStatus") & "</td><td>" & rs("unit") & "</td><td>" & rs("Attending") & "</td><td>" & appt & "</td><td><input type=radio name=hepConsent" & rs("ReferralID") & " value=Yes"
  If rs("HepConsent") = "Yes" Then Response.Write " checked"
  Response.Write ">Yes <input type=radio name=hepConsent" & rs("ReferralID") & " value=No"
  If rs("HepConsent") = "No" Then Response.Write " checked"
  Response.Write ">No <input type=radio name=hepConsent" & rs("ReferralID") & " value=N/A"
  If rs("HepConsent") = "N/A" Then Response.Write " checked"
  Response.Write ">N/A"
  If Request("status") = "Complete" Then Response.Write " <input type=radio name=hepConsent" & rs("ReferralID") & " value=''>Blank"
  Response.Write "</td><td><textarea style='font:9pt Arial' rows=3 cols=40 name=hepConsentComment" & rs("ReferralID") & ">" & rs("HepConsentComment") & "</textarea></td></tr>"
  If bgColor = oddColor Then
    bgColor = evnColor
  Else
    bgColor = oddColor
  End If
  rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
conn_mind.Close
Set conn_mind = Nothing
%>
</table>
<input type=submit value=Save>
</form>
</center>
</body>
</html>