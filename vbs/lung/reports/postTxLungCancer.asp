<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
Dim conn_max,conn_mind,rs,rs2,rptd,sqld,ctc,oddColor,evnColor,bgColor
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = CreateObject("ADODB.Connection")
conn_mind.open Session("conn_mind")
If Len(Request("begDt")) > 0 And Len(Request("endDt")) > 0 Then
  rptd = "<br>Tx between " & Request("begDt") & " and " & Request("endDt")
  sqld = " AND t.TxDate between '" & Request("begDt") & "' and '" & Request("endDt") & "'"
End If
Response.Write "<HTML><body bgcolor=white style='font:10pt Arial'><head><title>Post-Tx Lung Cancer Screening Report</title></head><center>" & _
"<P><FONT SIZE=2><B>Post-Tx Lung Cancer Screening"&rptd&"</B></FONT>"
If Request("ex") <> 1 Then Response.Write "<br><a href='postTxLungCancer.asp?ex=1&begDt="&Request("begDt")&"&endDt="&Request("endDt")&"'><font size=1 color=blue>Export to Excel</font></a>"
Response.Write "<P/><TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'><TR bgcolor=lightyellow><TD><B>Name</TD><TD><B>MRN</TD><TD><B>Tx</TD><TD><B>Last Chest CT</TD></TR>"

Set rs = conn_max.Execute("SELECT distinct Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),d.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),t.TxDate" & _
" FROM PatientDemographic d,LungTransplants t" & _
" WHERE d.LungPatient = 1" & _
" AND d.LastName not like 'zz%'" & _
" AND d.LungCancerScreen = 1" & _
" AND d.PatientID = t.PatientID" & sqld & _
" AND t.TxDate = (SELECT MAX(t1.TxDate) FROM LungTransplants t1 WHERE t.PatientID = t1.PatientID)" & _
" ORDER BY Name")
Do Until rs.EOF
  ctc = ""
  Set rs2 = conn_mind.Execute("SELECT p.comp_date,c.code_descr" & _
  " FROM rad_proc p,dd_code c" & _
  " WHERE p.pat_no = '" & rs("MRN") & "'" & _
  " AND p.status = 'F'" & _
  " AND p.exam_cd = c.code_value" & _
  " AND c.attr_name = 'rad_exam'" & _
  " AND upper(c.code_descr) like '%CT CHEST%'" & _
  " ORDER BY p.comp_date desc")
  If Not rs2.EOF Then ctc = rs2(0) & ": " & rs2(1)
  rs2.Close
  Response.Write "<TR bgcolor=" & bgColor & "><TD>" & rs("Name") & "</TD>" & _
  "<TD><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=demog&page=vbs/lung/patient/summary.asp&ID=" & rs("PatientID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
  "<TD>" & rs("TxDate") & "</TD><TD nowrap>" & ctc & "</TD></TR>"
  If bgColor = oddColor Then
    bgColor = evnColor
  Else
    bgColor = oddColor
  End If
  rs.MoveNext
Loop
rs.Close
conn_max.Close
conn_mind.Close%>
</table></center></body></html>