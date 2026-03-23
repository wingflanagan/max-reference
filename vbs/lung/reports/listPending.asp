<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><font face=arial size=4>UW Medicine Lung Transplant Program<br>
<font size=3><b>Patients Workup on Hold as of <%=Date%></b></font>
<%
If Request("ex") <> 1 Then Response.Write "<br><a href=listPending.asp?ex=1><font size=1 color=blue>Export to Excel</font></a>"
%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
<tr bgcolor=lightyellow>
<%
Dim conn_max,rs,sql,field,oddColor,evnColor,bgColor

oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = Server.CreateObject("ADODB.Recordset")

sql = "SELECT distinct 'Patient Name'=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID," & _
"'Referral Date'=isnull(w.ReferralDate,''),Attending=isnull(a.Name,'')," & _
"'Cell Phone'=d.CellPhone,'Home Phone'=d.HomePhone" & _
" FROM PatientDemographic d" & _
" left join WorkupLung w ON d.PatientID = w.PatientID AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupLung w1 WHERE w.PatientID = w1.PatientID)" & _
" left join LungAttendings a ON w.SurgeonUPIN = a.UPIN" & _
" WHERE d.LungPatient = 1" & _
" AND d.LungPatientStatus = 'Workup on Hold'" & _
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
      Response.write "<td><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=demog&page=vbs/lung/patient/demographic.asp&ID=" & rs("PatientID") & "&MRN=" & field.value & ">" & field.value & "</a></td>"
    ElseIf field.name = "Referral Date" And field.value = "1/1/1900" Then
      Response.write "<td>&nbsp;</td>"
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
%>
</table>
</center>
</body>
</html>