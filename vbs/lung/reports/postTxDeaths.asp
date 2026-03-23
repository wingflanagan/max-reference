<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
Dim conn_max,rs,rptd,sqld,oddColor,evnColor,bgColor
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

If Len(Request("begDt")) > 0 And Len(Request("endDt")) Then
  rptd = " between " & Request("begDt") & " and " & Request("endDt")
  sqld = " AND d.DeathDate between '" & Request("begDt") & " 00:00:00' and '" & Request("endDt") & " 23:59:59'"
Else
  Response.Write "<P><FONT COLOR=RED>Must enter a date range."
  Response.End
End If
Response.Write "<HTML><body bgcolor=white style='font:10pt Arial'><head><title>Lung Post-Tx Deaths Report</title></head><center>" & _
"<P><FONT SIZE=2><B>Lung Post-Tx Deaths" & rptd & "</B></FONT>"
If Request("ex") <> 1 Then Response.Write "<br><a href='postTxDeaths.asp?ex=1&begDt="&Request("begDt")&"&endDt="&Request("endDt")&"'><font size=1 color=blue>Export to Excel</font></a>"
Response.Write "<P/><TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'><TR bgcolor=lightyellow><TD><B>Name</TD><TD><B>MRN</TD><TD><B>Status</TD><TD><B>Death Date</TD><TD><B>Tx Date</TD></TR>"

Set rs = conn_max.Execute("SELECT distinct Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),d.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),d.LungPatientStatus,d.DeathDate,t.TxDate" & _
" FROM PatientDemographic d,LungTransplants t" & _
" WHERE d.LungPatient = 1" & sqld & _
" AND d.PatientID = t.PatientID" & _
" ORDER BY Name")
Do Until rs.EOF
  Response.Write "<TR bgcolor=" & bgColor & "><TD>" & rs("Name") & "</TD>" & _
  "<TD><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=demog&page=vbs/lung/patient/summary.asp&ID=" & rs("PatientID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
  "<TD>" & rs("LungPatientStatus") & "</TD><TD>" & rs("DeathDate") & "</TD><TD>" & rs("TxDate") & "</TD></TR>"
  If bgColor = oddColor Then
    bgColor = evnColor
  Else
    bgColor = oddColor
  End If
  rs.MoveNext
Loop
rs.Close
conn_max.Close%>
</table></center></body></html>