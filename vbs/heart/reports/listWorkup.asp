<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white style='font:10pt Arial'>
<center>
<%
Dim conn_max,conn_mind,rs,rs1,rsm,sql,sqls,hdg,MRN,refProv,appt,nowDt,finClear,mcsi,pstInd,pst,study,txEval,admit,cnt,oddColor,evnColor,bgColor
nowDt = Date
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
pstInd = "False"
If Request("type") = "A" Then
  hdg = "Workups"
  sqls = " AND (d.HeartPatientStatus like '%Workup in Progress%' OR (d.HeartPatientStatus in ('Status 7','New Referral') AND w.Status = 'In Workup'))"
ElseIf Request("type") = "W" Then
  hdg = "Workups in Progress"
  sqls = " AND d.HeartPatientStatus like '%Workup in Progress%'"
  pstInd = "True"
ElseIf Request("type") = "R" Then
  hdg = "New Referral Workups"
  sqls = " AND d.HeartPatientStatus = 'New Referral' AND w.Status = 'In Workup'"
  pstInd = "True"
ElseIf Request("type") = "C" Then
  hdg = "Congenital Workups"
  sqls = " AND d.HeartPatientStatus = 'Congenital/Workup in Progress'"
ElseIf Request("type") = "N" Then
  hdg = "Noncongenital Workups"
  sqls = " AND (d.HeartPatientStatus in ('Workup in Progress','Destination Therapy/Workup in Progress') OR (d.HeartPatientStatus in ('Status 7','New Referral') AND w.Status = 'In Workup'))"
ElseIf Request("type") = "D" Then
  hdg = "Deferred Workups"
  sqls = " AND d.HeartPatientStatus = 'Deferred'"
ElseIf Request("type") = "L" Then
  hdg = "Active - Heart List"
  sqls = " AND d.HeartPatientStatus = 'Active - Heart List'"
  pstInd = "True"
ElseIf Request("type") = "7" Then
  hdg = "Status 7"
  sqls = " AND d.HeartPatientStatus = 'Status 7'"
  pstInd = "True"
End If

If Request("att") <> "All" Then
  sqls = sqls & " AND w.SurgeonUPIN = '" & Request("att") & "'"
  Set rs = conn_max.Execute("SELECT Name FROM HeartAttendings WHERE UPIN = '" & Request("att") & "'")
  If Not rs.EOF Then hdg = hdg & " for Dr. " & rs("Name")
  rs.Close
End If
%>
<p><font face=arial size=3>UWMC Heart Transplant Program</font><br><%=hdg%> as of <%=Now()%>
<%If Request("ex") <> 1 Then Response.Write "<br><a href='listWorkup.asp?ex=1&type="&Request("type")&"&att="&Request("att")&"'><font size=1 color=blue>Export to Excel</font></a>"%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
<tr bgcolor=lightyellow><td></td><td align=center><b>Patient Name</td><td align=center><b>MRN</td><td align=center><b>Status</td><td align=center><b>Next Appt</td><td align=center><b>Attending</td><td align=center><b>Referring</td><td align=center><b>MCS<br>Intropes</td>
<td align=center><b>Presented</td><td align=center><b>Finance<br>Cleared</td>
<%If pstInd Then Response.Write "<td align=center><b>Pending Studies</td>"%>
<td align=center><b>Comments</td></tr>
<%
Set rs = conn_max.Execute("SELECT PatName=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HeartPatientStatus" & _
",SWNoteDt=convert(varchar,d.SWNoteDt,101),w.ReferralID,Referred=convert(varchar,w.ReferralDate,101),a.Name,w.Status,w.VerifyInsByDate,VerifiedOn=convert(varchar,i.VerifiedOn,101),i.WUClear,i.TxClear" & _
",p.MechSptDevice,p.InotropicSupport,AntibioRegimt=isnull(p.AntibioRegimt,''),c.Committee" & _
" FROM PatientDemographic d,WorkupHeart w" & _
" left join PreTxHeartClinical p ON w.ReferralID = p.ReferralID" & _
" left join max_adm.HeartCommitteeConf c ON w.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM max_adm.HeartCommitteeConf c1 WHERE c.ReferralID = c1.ReferralID)" & _
" left join HeartAttendings a ON w.SurgeonUPIN = a.UPIN" & _
" left join Insurance i ON w.PatientID = i.PatientID AND i.OrderNum = 1 AND i.Inactive = 0" & _
" WHERE d.HeartPatient = 1" & sqls & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID)" & _
" ORDER BY PatName,w.ReferralDate desc")
Do While Not rs.EOF
  MRN = rs("MRN")
  appt = "&nbsp;"
  If rs("WUClear") = "Yes" Or rs("TxClear") = "Yes" Then
    finClear = "Yes"
  Else
    finClear = ""
  End If
  Set rsm = conn_mind.Execute("SELECT min(appt_start_dttm)" & _
  " FROM appt_sch a,dd_code d" & _
  " WHERE a.pat_no = '" & MRN & "'" & _
  " AND a.appt_start_dttm > getdate()" & _
  " AND a.rev_status = 'A'" & _
  " AND a.appt_status = 'SCH'" & _
  " AND a.appt_poc = d.code_value" & _
  " AND d.attr_name = 'CAD-PV1-3.1'" & _
  " AND upper(d.code_descr) like 'UWMC CARDI%'")
  If Not rsm.EOF Then appt = rsm(0)
  rsm.Close
  Set rsm = Nothing
  txEval = "&nbsp;"
  Set rsm = conn_mind.Execute("SELECT max(convert(varchar(10),sv_dt,101))" & _
  " FROM sv_find" & _
  " WHERE pat_no = '" & MRN & "'" & _
  " AND mcode = 'Z01.818'")
  If Not rsm.EOF Then txEval = rsm(0)
  rsm.Close
  Set rsm = Nothing
  admit = "&nbsp;"
  Set rsm = conn_mind.Execute("SELECT sv_dt=convert(varchar(10),i.sv_dt,101),t.unit_cd" & _
  " FROM sv_ip i,transfer t" & _
  " WHERE i.pat_no = '" & MRN & "'" & _
  " AND i.pat_no = t.pat_no" & _
  " AND i.sv_seq = t.sv_seq" & _
  " AND t.last_trans = 'y'")
  If Not rsm.EOF Then admit = rsm("sv_dt") & " " & rsm("unit_cd")
  rsm.Close
  refProv = ""
  Set rs1 = conn_max.Execute("SELECT LName,FName" & _
  " FROM qPhysicians" & _
  " WHERE PatientID = " & rs("PatientID") & _
  " AND Referring = 1" & _
  " AND Inactive = 0" & _
  " ORDER BY LName,FName")
  Do While Not rs1.EOF
    If Len(refProv) > 0 Then refProv = refProv & "<br>"
    refProv = refProv & rs1("LName") & ", " & rs1("FName")
    rs1.MoveNext
  Loop
  rs1.Close
  Set rs1 = Nothing
  pst = ""
  If pstInd Then
    Set rs1 = conn_max.Execute("SELECT Study,Other,StudyDate" & _
    " FROM HeartAdditionalStudies" & _
    " WHERE ReferralID = " & rs("ReferralID") & _
    " AND Len(Study) > 0" & _
    " AND isnull(Complete,0) = 0" & _
    " ORDER BY Replace(Study,'Other','zzOther'),StudyDate desc")
    Do While Not rs1.EOF
      If Len(pst) > 0 Then pst = pst & "<br>"
      If rs1("Study") = "Other" Then
        study = rs1("Other")
      Else
        study = rs1("Study")
      End If
      pst = pst & study
      If Len(rs1("StudyDate")) > 0 Then pst = pst & " (" & rs1("StudyDate") & ")"
      rs1.MoveNext
    Loop
    rs1.Close
    Set rs1 = Nothing
  End If
  mcsi = ""
  If Len(rs("MechSptDevice")) > 0 Then mcsi = rs("MechSptDevice")
  If Len(rs("InotropicSupport")) > 0 Then
    If Len(mcsi) > 0 Then mcsi = mcsi & "<br>"
    mcsi = mcsi & rs("InotropicSupport")
  End If
  cnt = cnt + 1
  Response.Write "<tr bgcolor=" & bgColor & " valign=top><td align=center>" & cnt & "</td><td>" & rs("PatName") & "</td>" & _
  "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=demog&page=vbs/heart/patient/demographic.asp&ID=" & rs("PatientID") & "&MRN=" & MRN & ">" & MRN & "</a></td><td>" & rs("HeartPatientStatus") & "</td>" & _
  "<td>" & appt & "</td><td>" & rs("Name") & "</td><td>" & refProv & "</td><td align=center>" & mcsi & "&nbsp;</td><td align=center>" & rs("Committee") & "</td><td align=center>" & finClear & "</td>"
  If pstInd Then Response.Write "<td nowrap>" & pst & "</td>"
  Response.Write "<td>" & Replace(rs("AntibioRegimt"),vbcrlf,"<br>") & "</td></tr>"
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
</center>
</body>
</html>