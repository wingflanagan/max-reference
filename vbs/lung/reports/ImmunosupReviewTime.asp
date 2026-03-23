<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
Dim conn_max,rs,rs1,rs2,sqld,sql,tReviews,hours,tHours
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
If Len(Request("begDt")) > 0 And Len(Request("endDt")) > 0 Then
  sqld = " AND i.ReviewDate between '" & Request("begDt") & "' and '" & Request("endDt") & "'" & _
  " AND i.MDReview in ('Erika D. Lease, MD','Siddhartha Kapnadak, MD','William Altemeier, MD','Mark Tonelli, MD','Kathleen Ramos, MD')"
Else
  Response.Write "<P><FONT COLOR=RED>Must enter a date range."
  Response.End
End If
Response.Write "<HTML><body bgcolor=white style='font:10pt Arial'><head><title>Immunosup Review Time</title></head><center>" & _
"<P><B>Immunosuppression Review<BR>" & Request("begDt") & " to " & Request("endDt") & "<BR>2 Min Avg Time Per Review</B></P>" & _
"<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'><TR bgcolor=lightyellow><TD></TD>"

sql = "SELECT year=Datepart(year,i.ReviewDate),month=Datepart(month,i.ReviewDate),reviews=count(distinct i.MDReview+convert(varchar,i.PatientID)+convert(varchar,i.ReviewDate))" & _
" FROM ImmunoReview i,LungTransplants t" & _
" WHERE i.PatientID = t.PatientID" & sqld & _
" GROUP BY Datepart(year,i.ReviewDate),Datepart(month,i.ReviewDate)" & _
" ORDER BY year,month"
Set rs = conn_max.Execute(sql)
Do Until rs.EOF
  Response.Write "<TD align=center>" & rs("month") & "-" & rs("year") & "</TD>"
  rs.MoveNext
Loop
Response.Write "<TD align=center>Total</TD></TR><TR><TD>Total Reviews</TD>"
rs.Requery
Do Until rs.EOF
  Response.Write "<TD align=center>" & rs("reviews") & "</TD>"
  tReviews = tReviews + rs("reviews")
  rs.MoveNext
Loop
Response.Write "<TD align=center>" & tReviews & "</TD></TR><TR><TD>Total Hours</TD>"
rs.Requery
Do Until rs.EOF
  hours = rs("reviews") * 2 / 60
  tHours = tHours + hours
  Response.Write "<TD align=center>" & Round(hours,2) & "</TD>"
  rs.MoveNext
Loop
Response.Write "<TD align=center>" & Round(tHours,2) & "</TD></TR></TABLE><P/>" & _
"<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'><TR bgcolor=lightyellow><TD align=center>Provider</TD>"
rs.Requery
Do Until rs.EOF
  Response.Write "<TD align=center>" & rs("month") & "-" & rs("year") & "</TD>"
  rs.MoveNext
Loop
rs.Close
Response.Write "<TD align=center>Total</TD></TR><TR>"
Set rs = conn_max.Execute("SELECT distinct i.MDReview" & _
" FROM ImmunoReview i,LungTransplants t" & _
" WHERE i.PatientID = t.PatientID" & sqld & _
" ORDER BY i.MDReview")
Do Until rs.EOF
  Response.Write "<TR><TD>" & rs("MDReview") & "</TD>"
  tHours = 0
  Set rs1 = conn_max.Execute(sql)
  Do Until rs1.EOF
    Set rs2 = conn_max.Execute("SELECT reviews=count(distinct i.MDReview+convert(varchar,i.PatientID)+convert(varchar,i.ReviewDate))" & _
    " FROM ImmunoReview i,LungTransplants t" & _
    " WHERE i.PatientID = t.PatientID" & _
    " AND i.MDReview = '" & rs("MDReview") & "'" & _
    " AND Datepart(year,i.ReviewDate) = " & rs1("year") & _
    " AND Datepart(month,i.ReviewDate) = " & rs1("month"))
    If Not rs2.EOF Then
      hours = rs2("reviews") * 2 / 60
      tHours = tHours + hours
      Response.Write "<TD align=center>" & Round(hours,2) & "</TD>"
    Else
      Response.Write "<TD>0</TD>"
    End If
    rs2.Close
    rs1.MoveNext
  Loop
  rs1.Close
  Response.Write "<TD align=center>" & Round(tHours,2) & "</TD></TR>" & _
  rs.MoveNext
Loop
rs.Close
Response.Write "<TR><TD>Total Hours</TD>"
tHours = 0
Set rs = conn_max.Execute(sql)
Do Until rs.EOF
  hours = rs("reviews") * 2 / 60
  tHours = tHours + hours
  Response.Write "<TD align=center>" & Round(hours,2) & "</TD>"
  rs.MoveNext
Loop
rs.Close
conn_max.Close
Response.Write "<TD align=center>" & Round(tHours,2) & "</TD></TR></TABLE></center></body></html>"
%>