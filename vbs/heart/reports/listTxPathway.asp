<%Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white style='font:10pt Arial'><center>
<%Dim conn_max,conn_mind,rs,rs1,rptTable,admitDt,dischDt,los,iLos,icuLos,sv_seq,xfer5NE,xferPO,poLos,popLos
Function sqlStr(str)
  sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
rptTable = "##rpt_"&Session("user_id")&"_"&DatePart("h",Now())&"_"&DatePart("n",Now())&"_"&DatePart("s",Now())
conn_max.Execute("CREATE TABLE " & rptTable & " (Name varchar(80),MRN char(8),PatientID int,ReferralID int,TxID int,TxDate datetime,admitDt datetime,dischDt datetime,los varchar(10),icuLos varchar(10),xfer5NE datetime,popLos varchar(10))")
Set rs = conn_max.Execute("SELECT DISTINCT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),t.*" & _
" FROM PatientDemographic d" & _
",WorkupHeart w" & _
",HeartTransplants t" & _
" WHERE d.HeartPatient = 1" & _
" AND d.LastName not like 'zz%'" & _
" AND d.PatientType != 'Outside Tx'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = t.ReferralID" & _
" AND YEAR(t.TxDate) = " & Request("txYear") & _
" AND NOT EXISTS (SELECT * FROM HeartTransplants t1 WHERE t.PatientID = t1.PatientID AND t.TxDate != t1.TxDate)" & _
" ORDER BY t.TxDate desc")
Do Until rs.EOF
  admitDt = ""
  dischDt = ""
  los = ""
  Set rs1 = conn_mind.Execute("SELECT sv_dt,disch_dt=isnull(disch_dt,'12/31/9999'),los=datediff(dd,sv_dt,disch_dt),sv_seq" & _
  " FROM sv_ip" & _
  " WHERE pat_no = '" & rs("MRN") & "'" & _
  " AND convert(date,sv_dt) <= '" & rs("TxDate") & "'" & _
  " ORDER BY sv_dt desc")
  If Not rs1.EOF Then
    admitDt = rs1("sv_dt")
    dischDt = rs1("disch_dt")
    los = rs1("los")
    sv_seq = rs1("sv_seq")
    rs1.Close
    iLos = 0
    icuLos = ""
    Set rs1 = conn_mind.Execute("SELECT datediff(dd,eff_from_dttm,eff_thru_dttm)" & _
    " FROM transfer" & _
    " WHERE pat_no = '" & rs("MRN") & "'" & _
    " AND sv_seq = " & sv_seq & _
    " AND unit_cd in ('5SA','5SE')")
    Do While Not rs1.EOF
      iLos = iLos + rs1(0)
      rs1.MoveNext
    Loop
    rs1.Close
    If iLos > 0 Then icuLos = CStr(iLos)
    xfer5NE = ""
    Set rs1 = conn_mind.Execute("SELECT eff_from_dttm=convert(varchar,eff_from_dttm,101)" & _
    " FROM transfer" & _
    " WHERE pat_no = '" & rs("MRN") & "'" & _
    " AND sv_seq = " & sv_seq & _
    " AND eff_from_dttm > '" & admitDt & "'" & _
    " AND unit_cd = '5NE'" & _
    " ORDER BY eff_from_dttm")
    If Not rs1.EOF Then xfer5NE = rs1("eff_from_dttm")
    rs1.Close
    xferPO = "12/31/9999"
    Set rs1 = conn_mind.Execute("SELECT eff_thru_dttm" & _
    " FROM transfer" & _
    " WHERE pat_no = '" & rs("MRN") & "'" & _
    " AND sv_seq = " & sv_seq & _
    " AND eff_thru_dttm > '" & admitDt & "'" & _
    " AND unit_cd in ('OR','MOR')" & _
    " ORDER BY eff_thru_dttm desc")
    If Not rs1.EOF Then xferPO = rs1("eff_thru_dttm")
    rs1.Close
    poLos = 0
    popLos = ""
    Set rs1 = conn_mind.Execute("SELECT datediff(dd,eff_from_dttm,eff_thru_dttm)" & _
    " FROM transfer" & _
    " WHERE pat_no = '" & rs("MRN") & "'" & _
    " AND sv_seq = " & sv_seq & _
    " AND eff_from_dttm >= '" & xferPO & "'" & _
    " AND unit_cd not in ('OR','MOR')")
    Do While Not rs1.EOF
      poLos = poLos + rs1(0)
      rs1.MoveNext
    Loop
    rs1.Close
    If poLos > 0 Then popLos = CStr(poLos)
    conn_max.Execute("INSERT INTO " & rptTable & " VALUES ('" & sqlStr(rs("Name")) & "','" & rs("MRN") & "'," & rs("PatientID") & "," & rs("ReferralID") & "," & rs("TxID") & ",'" & rs("TxDate") & "','" & admitDt & "','" & _
    dischDt & "','" & los & "','" & icuLos & "','" & xfer5NE & "','" & popLos & "')")
  Else
    rs1.Close
  End If
  rs.MoveNext
Loop
rs.Close%>
<p><b>UWMC Cardiac Transplant Care Pathway Tracking (New Transplants only): <%=Request("txYear")%></b>
<%If Request("ex") <> 1 Then Response.Write "<br><a href='listTxPathway.asp?ex=1&txYear="&Request("txYear")&"'><font size=1 color=blue>Export to Excel</font></a>"%>
</p><TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>
<TR bgcolor=lightyellow><TD><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Tx Date</TD><td align=center><b>Admitted</td><td align=center><b>ICU LOS</td><td align=center><b>5NE Trans</td>
<td align=center><b>Post-Op LOS</td><td align=center><b>Discharged</td><td align=center><b>Total LOS</td></tr>
<%Set rs = conn_max.Execute("SELECT * FROM " & rptTable & " WHERE dischDt = '12/31/9999' ORDER BY Name")
If Not rs.EOF Then Response.Write "<TR bgcolor=orange><TD colspan=9 align=center><b>Still Admitted</TD></TR>"
Do While Not rs.EOF
  Response.Write "<TR><TD>" & rs("Name") & "</TD><TD><a target=_blank href="&Session("max2Url")&"heart/default.aspx?tab=tx&page=vbs/heart/transplant/logistic.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
  "<TD>" & rs("TxDate") & "</TD><td>" & FormatDateTime(rs("admitDt"),2) & "</td><td align=center>" & rs("icuLos") & "</td><td align=center>" & Replace(rs("xfer5NE"),"1/1/1900","") & "</td><td align=center>" & rs("popLos") & "</td><td></td><td align=center>" & rs("los") & "</td></TR>"
  rs.MoveNext
Loop
rs.Close
Set rs = conn_max.Execute("SELECT * FROM " & rptTable & " WHERE dischDt != '12/31/9999' ORDER BY Name")
If Not rs.EOF Then Response.Write "<TR bgcolor=lightblue><TD colspan=9 align=center><b>Discharged</TD></TR>"
Do While Not rs.EOF
  Response.Write "<TR><TD>" & rs("Name") & "</TD><TD><a target=_blank href="&Session("max2Url")&"heart/default.aspx?tab=tx&page=vbs/heart/transplant/logistic.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
  "<TD>" & rs("TxDate") & "</TD><td>" & FormatDateTime(rs("admitDt"),2) & "</td><td align=center>" & rs("icuLos") & "</td><td align=center>" & Replace(rs("xfer5NE"),"1/1/1900","") & "</td><td align=center>" & rs("popLos") & "</td><td>" & rs("dischDt") & "</td><td align=center>" & rs("los") & "</td></TR>"
  rs.MoveNext
Loop
rs.Close
conn_max.Close
conn_mind.Close
Response.Write "</TABLE></CENTER></HTML>"
%>