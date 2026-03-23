<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"

Dim conn_max,conn_mind,rs,rs1,hdrd,sqld,lastAppt,oddColor,evnColor,bgColor,dueY,reviewMY,reviewDt

If Len(Request("Decision")) > 0 Then
  hdrd = "<br>" & Request("Decision")
  sqld = " AND c.Decision like '" & Request("Decision") & "%'"
End If
%>
<html>
<head><title>Lung Tx Committee Decision Report</title></head>
<body bgcolor=white style='font:10pt Arial'>
<center>
<p><b>UW Medicine Lung Transplant Program
<br>Committee Decision Report
<br><%=Request("ComBegDt")%> to <%=Request("ComEndDt")%><%=hdrd%>
<%
If Request("ex") <> 1 Then Response.Write "<br><a href='listCommittee.asp?Decision=" & Request("Decision") & "&ComBegDt=" & Request("ComBegDt") & "&ComEndDt=" & Request("ComEndDt") & "&ex=1'></b><font size=1 color=blue>Export to Excel</font></a>"

oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
dueY = Right(Request("dueMY"),4)
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
%>
</p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>
<TR bgcolor=lightyellow valign=bottom><TD><B>Name</TD><TD><B>MRN</TD><TD><B>Status</TD><TD><B>Referred</TD><TD><B>Last Appt</TD><TD><B>Last Committee Date</TD><TD><B>Last Committee Decision</TD></TR>
<%
Set rs = conn_max.Execute("SELECT distinct d.LastName,d.FirstName,d.MiddleName,d.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),d.LungPatientStatus,w.ReferralDate,w.ReferralID,c.Committee,c.Decision" & _
" FROM PatientDemographic d," & _
" WorkupLung w," & _
" LungCommitteeConf c" & _
" WHERE d.LungPatient = 1" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = c.ReferralID" & sqld & _
" AND c.Committee between '" & Request("ComBegDt") & "' AND '" & Request("ComEndDt") & "'" & _
" AND c.Committee = (SELECT MAX(c1.Committee)" & _
" FROM LungCommitteeConf c1" & _
" WHERE c.ReferralID = c1.ReferralID)" & _
" ORDER BY d.LastName,d.FirstName,d.MiddleName")
Do Until rs.EOF
  Set rs1 = conn_mind.Execute("SELECT convert(date,max(appt_start_dttm))" & _
  " FROM appt_sch" & _
  " WHERE pat_no = '" & rs("MRN") & "'" & _
  " AND appt_poc in ('034','041','406','554','555')" & _
  " AND appt_start_dttm <= getdate()" & _
  " AND rev_status = 'A'" & _
  " AND appt_status in ('AR','COM')")
  If Not rs1.EOF Then
    lastAppt = rs1(0)
  Else
    lastAppt = ""
  End If
  rs1.Close
  Set rs1 = Nothing

  Response.Write "<TR bgcolor=" & bgColor & "><TD>" & rs("LastName") & ", " & rs("FirstName") & " " & rs("MiddleName") & "</TD>" & _
  "<TD><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=pretx&page=vbs/lung/pre-tx/preTxOutcome.asp&Referral=" & rs("ReferralID") & "&ID=" & rs("PatientID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
  "<TD>" & rs("LungPatientStatus") & "</TD>" & _
  "<TD>" & rs("ReferralDate") & "</TD>" & _
  "<TD>" & lastAppt & "</TD>" & _
  "<TD align=center>" & rs("Committee") & "</TD>" & _
  "<TD align=center>" & rs("Decision") & "</TD></TR>"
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