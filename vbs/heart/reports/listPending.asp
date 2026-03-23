<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><font face=arial size=4>UWMC Heart Transplant Program<br>
<font size=3><b>Patients Workup on Hold as of <%=Now()%></b></font>
<%
If Request("ex") <> 1 Then Response.Write "<br><a href=listPending.asp?ex=1><font size=1 color=blue>Export to Excel</font></a>"
%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
<tr bgcolor=lightyellow>
<%
Dim conn_max,conn_mind,rs,rsm,sql,field,MRN,nowDt,comments,oddColor,evnColor,bgColor

nowDt = Date
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
Set rs = Server.CreateObject("ADODB.Recordset")

sql = "SELECT distinct 'Patient Name'=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID," & _
"'Referral Date'=isnull(w.ReferralDate,''),Attending=isnull(a.Name,'')," & _
"'Cell Phone'=d.CellPhone,'Home Phone'=d.HomePhone" & _
" FROM PatientDemographic d" & _
" left join WorkupHeart w ON d.PatientID = w.PatientID AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID)" & _
" left join HeartAttendings a ON w.SurgeonUPIN = a.UPIN" & _
" WHERE d.HeartPatient = 1" & _
" AND d.HeartPatientStatus = 'Workup on Hold'" & _
" ORDER BY 'Patient Name'"
rs.Open sql, conn_max, 1, 3
For each field in rs.Fields
  If field.name <> "PatientID" Then
    Response.Write "<td><b>" & field.name & "</td>"
  End If
Next
Response.Write "<td><b>Admitted</td><td><b>LOS</td><td><b>Unit</td><td><b>Comments</td></tr>"
Do while not rs.EOF
  Response.Write "<tr bgcolor=" & bgColor & ">"
  For each field in rs.Fields
    If field.name = "MRN" Then
      MRN = field.value
      Response.write "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=com&page=comList.aspx&ID=" & rs("PatientID") & "&MRN=" & MRN & ">" & MRN & "</a></td>"
    ElseIf field.name = "Referral Date" And field.value = "1/1/1900" Then
      Response.write "<td>&nbsp;</td>"
    ElseIf field.name <> "PatientID" Then
      Response.write "<td>" & field.value & "&nbsp;</td>"
    End If
  Next
  Set rsm = conn_mind.Execute("SELECT i.sv_dt,los=DateDiff(dd,convert(date,i.sv_dt),convert(date,getdate())),t.unit_cd" & _
  " FROM sv_ip i,sv s,transfer t" & _
  " WHERE i.pat_no = '" & MRN & "'" & _
  " AND isnull(i.disch_dt,'') = ''" & _
  " AND i.pat_no = s.pat_no" & _
  " AND i.sv_seq = s.sv_seq" & _
  " AND s.pat_no = t.pat_no" & _
  " AND s.sv_seq = t.sv_seq" & _
  " AND isnull(t.eff_thru_dttm,'') = ''" & _
  " AND t.last_trans = 'y'")
  If Not rsm.EOF Then
    Response.Write "<td>" & rsm("sv_dt") & "</td><td align=center>" & rsm("los") & "</td><td>" & rsm("unit_cd") & "</td>"
  Else
    Response.Write "<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>"
  End If
  rsm.Close
  Set rsm = Nothing
  Set rsm = conn_max.Execute("SELECT isnull(AntibioRegimt,'') FROM PreTxHeartClinical WHERE PatientID = " & rs("PatientID") & " ORDER BY ReferralID desc")
  If Not rsm.EOF Then
    comments = Replace(rsm(0),vbcrlf,"<br>")
  Else
    comments = ""
  End If
  rsm.Close
  Set rsm = Nothing
  Response.Write "<td>" & comments & "&nbsp;</td></tr>"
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