<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%LogAccess "heart",""
Server.ScriptTimeout=600
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"

Dim conn_max,conn_mindu,conn_mindh,rs,rsm,mcodes,appts,cnt

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")

If Len(Request("attending")) = 0 Then
  Response.Write "<p><font color=red><b>Must select an Attending."
  Response.End
End If
%>
<html>
<head>
<title>MAX Waiting List</title>
<style type="text/css">
table { page-break-inside:auto }
thead { display:table-header-group }
tr    { page-break-inside:avoid; page-break-after:auto }
</style>
</head>
<body bgcolor=white style='font:10pt Arial'>
<center>
<font size=4>UWMC Heart Transplant Program</font><br>
<font size=3><%=Request("attending")%> Post Tx Appointments as of <%=Now()%></font>
<%If Request("ex") <> 1 Then Response.Write "<br><a href=listPostTxAppts.asp?attending="&Request("attending")&"&ex=1><font size=1 color=blue>Export to Excel</font></a>"%>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>
<thead>
<TR bgcolor=lightyellow><TD ALIGN=CENTER><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Tx</TD><TD ALIGN=CENTER><B>Last Lab</TD><TD ALIGN=CENTER><B>Appts</TD></TR>
</thead>
<%
Set rs = conn_max.Execute("SELECT distinct mcode FROM HeartLabCode WHERE LabNum > 0")
Do Until rs.EOF
  If Len(mcodes) > 0 Then mcodes = mcodes & ","
  mcodes = mcodes & "'" & Replace(rs(0),",","','") & "'"
  rs.MoveNext
Loop
rs.Close

Set rs = conn_max.Execute("SELECT distinct Name=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,w.ReferralDate,w.ReferralID,t.TxID,t.TxDate" & _
" FROM PatientDemographic d,WorkupHeart w,HeartAttendings a,HeartTransplants t" & _
" WHERE d.HeartPatient = 1" & _
" AND d.PatientID = w.PatientID" & _
" AND w.SurgeonUPIN = a.UPIN" & _
" AND a.Name = '" & Request("attending") & "'" & _
" AND w.ReferralID = t.ReferralID" & _
" AND t.TxDate = (SELECT MAX(t1.TxDate) FROM HeartTransplants t1 WHERE t.PatientID = t1.PatientID)" & _
" ORDER BY Name")
Do Until rs.EOF
  appts = ""
  Set rsm = conn_mindu.Execute("SELECT a.appt_start_dttm" & _
  " FROM appt_sch a,dd_code d" & _
  " WHERE a.pat_no = '" & rs("MRN") & "'" & _
  " AND a.appt_start_dttm > getdate()" & _
  " AND a.rev_status = 'A'" & _
  " AND a.appt_status = 'SCH'" & _
  " AND a.appt_poc = d.code_value" & _
  " AND d.attr_name = 'CAD-PV1-3.1'" & _
  " AND d.code_descr = 'UWMC CARDIOLOGY'" & _
  " ORDER BY a.appt_start_dttm")
  Do Until rsm.EOF
    If Len(appts) > 0 Then appts = appts & "<br>"
    appts = appts & rsm(0)
    rsm.MoveNext
  Loop
  rsm.Close
  If Len(appts) > 0 Then
    Response.Write "<TR VALIGN=TOP><TD>" & rs("Name") & "</TD><TD><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=tx&page=vbs/heart/transplant/logistic.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
    "</TD><TD ALIGN=LEFT>" & rs("TxDate") & "</TD><TD>" & lastLab(rs("MRN"),rs("PatientID")) & "</TD><TD>" & appts & "</TD></TR>"
    cnt= cnt + 1
  End If
  rs.MoveNext
Loop
rs.Close
conn_max.Close
Set conn_max = Nothing
conn_mindu.Close
Set conn_mindu = Nothing
conn_mindh.Close
Set conn_mindh = Nothing
If cnt = 0 Then Response.Write "<TR><TD colspan=5 ALIGN=CENTER>None</TD></TR>"

Function lastLab(MRN,patientId)
  Dim sqlm,rsm,minduDt,mindhDt,maxDt

  sqlm = "SELECT isnull(max(l.collect_dttm),'1/1/1900')" & _
  " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
  " WHERE i1.id = '" & MRN & "'" & _
  " AND i1.ent_id = i2.ent_id" & _
  " AND i2.id = l.pat_no" & _
  " AND l.test_mcode in (" & mcodes & ")"
  Set rsm = conn_mindu.Execute(sqlm)
  If Not rsm.EOF Then minduDt = rsm(0)
  rsm.Close

  Set rsm = conn_mindh.Execute(sqlm)
  If Not rsm.EOF Then mindhDt = rsm(0)
  rsm.Close

  Set rsm = conn_max.Execute("SELECT isnull(max(l.LabDate),'1/1/1900')" & _
  " FROM LabValues l,HeartLabCode c" & _
  " WHERE l.PatientID = " & patientId & _
  " AND l.LabNum = c.LabNum")
  If Not rsm.EOF Then maxDt = rsm(0)
  rsm.Close
  If CDate(minduDt) >= CDate(mindhDt) And CDate(minduDt) > CDate(maxDt) Then
    lastLab = minduDt
  ElseIf CDate(mindhDt) >= CDate(minduDt) And CDate(mindhDt) > CDate(maxDt) Then
    lastLab = mindhDt
  ElseIf CDate(maxDt) > CDate("1/1/1900") Then
    lastLab = maxDt
  Else
    lastLab = ""
  End If
End Function
%>
</table>
</center>
</body>
</html>