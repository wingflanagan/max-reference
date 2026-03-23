<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
Dim conn_max,conn_mind,rs,rs1,rptd,sqld,MRN,admitDt,cnt,htm,oddColor,evnColor,bgColor

oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.connection")
conn_mind.open Session("conn_mind")
If Len(Trim(Request("days"))) = 0 Then
  Response.Write "<P><FONT COLOR=RED>Must enter days within."
  Response.End
ElseIf Len(Request("begDt")) > 0 And Len(Request("endDt")) Then
  rptd = " between " & Request("begDt") & " and " & Request("endDt")
  sqld = " AND t.TxDate between '" & Request("begDt") & " 00:00:00' and '" & Request("endDt") & " 23:59:59'"
End If
Response.Write "<HTML><body bgcolor=white style='font:8pt Arial'><head><title>Lung Post-Tx Readmits Report</title></head><center>" & _
"<P><FONT SIZE=2><B>Lung Post-Tx Readmits within " & Request("days") & " days" & rptd & "</B></FONT>"
If Request("ex") <> 1 Then Response.Write "<br><a href='listReadmits.asp?ex=1&sortBy="&Request("sortBy")&"&days="&Request("days")&"&begDt="&Request("begDt")&"&endDt="&Request("endDt")&"'><font size=1 color=blue>Export to Excel</font></a>"
Response.Write "<P/><TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" & _
"<TR bgcolor=lightyellow><TD><B><a href='listReadmits.asp?sortBy=Name&days="&Request("days")&"&begDt="&Request("begDt")&"&endDt="&Request("endDt")&"'><font color=purple>Name</a></TD>" & _
"<TD><B>MRN</TD><TD><B>Age</TD><TD><B>Pre-Tx Dx</TD><TD ALIGN=CENTER><B><a href='listReadmits.asp?sortBy=TxDate desc,Name&days="&Request("days")&"&begDt="&Request("begDt")&"&endDt="&Request("endDt")&"'><font color=purple>Tx Date</a></TD>" & _
"<TD ALIGN=CENTER><B>Tx LAS</TD><TD><B>Admitted</TD><TD><B>Discharged</TD><TD><B>LOS</TD><TD><B>Readmitted</TD><TD><B>Days</TD><TD><B>Readmit Dx</TD></TR>"
Set rs = Server.CreateObject("ADODB.Recordset")
rs.Open "SELECT Name=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.DOB,p.*,d.PatientID,w.ReferralID,t.TxID,t.TxDate,TxLas=wt.LASScore,TxLasDt=wt.StartDate" & _
" FROM PatientDemographic d," & _
" WorkupLung w," & _
" PreTxLungClinical p," & _
" LungTransplants t" & _
" LEFT JOIN LungWaitList wt ON t.ReferralID = wt.ReferralID" & _
" AND wt.StartDate = (SELECT MAX(wt1.StartDate) FROM LungWaitList wt1 WHERE wt.ReferralID = wt1.ReferralID AND wt1.LASScore is not null AND wt1.StartDate <= t.TxDate)" & _
" WHERE d.LungPatient = 1" & _
" AND d.LastName not like 'zz%'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = p.ReferralID" & _
" AND p.ReferralID = t.ReferralID" & sqld & _
" ORDER BY " & Request("sortBy"), conn_max, 1, 3
Do Until rs.EOF
  MRN = trim(rs("MRN"))
  Set rs1 = conn_mind.Execute("SELECT convert(date,sv_dt)" & _
  " FROM sv_ip" & _
  " WHERE pat_no = '" & MRN & "'" & _
  " AND convert(date,sv_dt) <= '" & rs("TxDate") & "'" & _
  " ORDER BY sv_dt desc")
  If Not rs1.EOF Then
    admitDt = rs1(0)
    rs1.Close
    htm = "<TR bgcolor=" & bgColor & "><TD>" & trim(rs("Name")) & "</TD><TD><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=tx&page=vbs/lung/transplant/logistic.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & MRN & ">" & MRN & "</a></TD>" & _
    "<TD>" & Int((Date-rs("DOB"))/365.25) & "</TD><TD>" & getDx(rs("PrimDx"),rs("PrimDxSpecify"),rs("iipAIP"),rs("iipBOOP"),rs("iipDIP"),rs("iipIPF"),rs("iipNIP"),rs("iipLIP"),rs("iipRB")) & "</TD><TD>" & rs("TxDate") & "</TD><TD>" & rs("TxLas") & "</TD><TD>" & admitDt & "</TD>"
    cnt = 0
    Set rs1 = conn_mind.Execute("SELECT s.disch_dt,t.unit_cd,los=DateDiff(dd,convert(date,s.sv_dt),convert(date,s.disch_dt)),readmitDt=s1.sv_dt,readmitDays=DateDiff(dd,s.disch_dt,convert(date,s1.sv_dt)),s1.adm_dx" & _
    " FROM sv_ip s" & _
    " LEFT JOIN sv_ip s1" & _
    " ON s.pat_no = s1.pat_no" & _
    " AND s1.sv_dt > s.sv_dt" & _
    " AND DateDiff(dd,s.disch_dt,convert(date,s1.sv_dt)) between 1 and " & Request("days") & _
    " LEFT JOIN transfer t" & _
    " ON s1.pat_no = t.pat_no" & _
    " AND s1.sv_seq = t.sv_seq" & _
    " AND t.last_trans = 'y'" & _
    " WHERE s.pat_no = '" & MRN & "'" & _
    " AND convert(date,s.sv_dt) = '" & admitDt & "'" & _
    " ORDER BY readmitDt")
    Do Until rs1.EOF
      If trim(rs1("unit_cd")) <> "U ED" Then
        If cnt = 0 Then
          htm = htm & "<TD>" & rs1("disch_dt") & "</TD><TD>" & rs1("los") & "</TD>"
        Else
          htm = "<TR><TD colspan=9></TD>"
        End If
        If Len(rs1("readmitDt")) > 0 Then Response.Write htm & "<TD>" & rs1("readmitDt") & "</TD><TD>" & rs1("readmitDays") & "</TD><TD>" & rs1("adm_dx") & "&nbsp;</TD></TR>"
        cnt = cnt + 1
    	If bgColor = oddColor Then
    	  bgColor = evnColor
    	Else
    	  bgColor = oddColor
    	End If
      End If
      rs1.MoveNext
    Loop
  End If
  rs1.Close
  rs.MoveNext
Loop
rs.Close
conn_max.Close
conn_mind.Close
%>
</table></center></body></html>