<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><font face=arial size=4>UWMC Heart Transplant Program<br>
<font size=3><b>Patients on Destination Therapy List as of <%=Date%></b></font>
<%
If Request("ex") <> 1 Then Response.Write "<br><a href=listDT.asp?ex=1><font size=1 color=blue>Export to Excel</font></a>"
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

sql = "SELECT 'Patient Name'=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,Age=d.DOB,Attending=a.Name," & _
"w.ReferralID,Device=p.MechSptDevice,Implanted=p.ImplantDate,'Cell Phone'=d.CellPhone,'Home Phone'=d.HomePhone" & _
" FROM PatientDemographic d," & _
" WorkupHeart w left join HeartAttendings a on w.SurgeonUPIN = a.UPIN," & _
" PreTxHeartClinical p" & _
" WHERE d.HeartPatient = 1" & _
" AND d.HeartPatientStatus like '%Destination Therapy%'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = p.ReferralID" & _
" ORDER BY 'Patient Name'"
rs.Open sql, conn_max, 1, 3
For each field in rs.Fields
  If field.name <> "PatientID" And field.name <> "ReferralID" Then Response.Write "<td><b>" & field.name & "</td>"
Next
Response.Write "</tr>"

Do While Not rs.EOF
  Response.Write "<tr bgcolor=" & bgColor & ">"
  For each field in rs.Fields
    If field.name = "MRN" Then
      Response.write "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/medHx.asp&Referral=" & rs("ReferralID") & "&ID=" & rs("PatientID") & "&MRN=" & field.value & ">" & field.value & "</a></td>"
    ElseIf field.name = "Age" Then
      Response.write "<td>" & Int((Date()-field.value)/365.25) & "</td>"
    ElseIf field.name <> "PatientID" And field.name <> "ReferralID" Then
      If field.name = "Implanted" And field.value = "1/1/1900" Then
        Response.write "<td>&nbsp;</td>"
      Else
        Response.write "<td>" & field.value & "&nbsp;</td>"
      End If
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