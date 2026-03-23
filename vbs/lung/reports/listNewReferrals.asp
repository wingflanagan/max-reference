<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><font face=arial size=4>UW Medicine Lung Transplant Program<br>
<font size=3><b>New Referral Patients as of <%=Date%></b></font>
<%
If Request("ex") <> 1 Then Response.Write "<br><a href=listNewReferrals.asp?ex=1><font size=1 color=blue>Export to Excel</font></a>"
%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
<tr bgcolor=lightyellow>
<%
Dim conn_max,conn_mind,rs,rs1,sql,field,apptDt,oddColor,evnColor,bgColor

oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = Server.CreateObject("ADODB.Recordset")
Set conn_mind = CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")

sql = "SELECT distinct 'Patient Name'=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID," & _
"'Referral Date'=isnull(w.ReferralDate,''),'Last Appt'='','Last Com'=isnull(c.ComDate,''),Attending=isnull(a.Name,'')," & _
"'Cell Phone'=d.CellPhone,'Home Phone'=d.HomePhone" & _
" FROM PatientDemographic d" & _
" left join LungCommunication c ON d.PatientID = c.PatientID AND c.ComDate = (SELECT MAX(c1.ComDate) FROM LungCommunication c1 WHERE c.PatientID = c1.PatientID)" & _
" left join WorkupLung w ON d.PatientID = w.PatientID AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupLung w1 WHERE w.PatientID = w1.PatientID)" & _
" left join LungAttendings a ON w.SurgeonUPIN = a.UPIN" & _
" WHERE d.LungPatient = 1" & _
" AND d.LungPatientStatus = 'New Referral'" & _
" ORDER BY 'Patient Name'"
rs.Open sql, conn_max, 1, 3

For each field in rs.Fields
  If field.name <> "PatientID" Then
    Response.Write "<td><b>" & field.name & "</td>"
  End If
Next
Response.Write "</tr>"
Do while not rs.EOF
  Response.Write "<tr bgcolor=" & bgColor & ">"
  For each field in rs.Fields
    If field.name = "MRN" Then
      sql = "SELECT sv_dt=convert(date,s.sv_dt)" & _
      " FROM sv s,dd_code c" & _
      " WHERE s.pat_no = '" & field.value & "'" & _
      " AND s.clinic_cd = c.code_value" & _
      " AND c.attr_name = 'CAD-PV1-3.1'" & _
      " AND c.code_descr like '%UW Medicine PULMONARY%'" & _
      " ORDER BY s.sv_dt desc"
      Set rs1 = conn_mind.Execute(sql)
      If Not rs1.EOF Then
        apptDt = rs1("sv_dt")
      Else
        apptDt = ""
      End If
      rs1.Close
      Response.write "<td><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=demog&page=vbs/lung/patient/demographic.asp&ID=" & rs("PatientID") & "&MRN=" & field.value & ">" & field.value & "</a></td>"
    ElseIf (field.name = "Referral Date" Or field.name = "Last Com") And field.value = "1/1/1900" Then
      Response.write "<td>&nbsp;</td>"
    ElseIf field.name = "Last Appt" Then
      Response.write "<td>" & apptDt & "&nbsp;</td>"
    ElseIf field.name <> "PatientID" Then
      Response.write "<td>" & field.value & "&nbsp;</td>"
    End If
  Next
  rs.MoveNext
  Response.Write "</tr>"
  If bgColor = oddColor Then
    bgColor = evnColor
  Else
    bgColor = oddColor
  End If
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