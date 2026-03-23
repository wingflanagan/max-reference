<%Option Explicit%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><b><font face=arial size=3>UW Medicine Lung Transplant Program
<br><font size=2>Post-Tx EBV Donor POS/Recipient NEG List
<br><%=Request("begTxDt")%> to <%=Request("endTxDt")%>
</font></font></b></p>
<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>
<TR bgcolor=lightyellow valign=bottom><TD><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Tx Date</TD><TD ALIGN=CENTER><B>EBV Donor</TD><TD ALIGN=CENTER><B>EBV Recipient</TD><TD><B>EBV PCR Results</TD></TR>
<%
Dim conn_max,conn_mindu,conn_mindh,rs,patientId,MRN,ebvDon,ebvRec
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")

Set rs = conn_max.Execute("SELECT distinct Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,t.TxDate,t.LEBV" & _
" FROM PatientDemographic d,LungTransplants t" & _
" WHERE d.LungPatient = 1" & _
" AND d.LastName not like 'zz%'" & _
" AND d.PatientID = t.PatientID" & _
" AND t.TxDate between '" & Request("begTxDt") & "' and '" & Request("endTxDt") & "'" & _
" ORDER BY t.TxDate desc")
Do Until rs.EOF
  MRN = rs("MRN")
  patientId = rs("PatientID")
  ebvDon = rs("LEBV")
  ebvRec = getEBVStatus()
  If ebvDon = "POS" And InStr(LCase(ebvRec),"neg") > 0 Then
    Response.Write"<TR VALIGN=TOP><TD>" & rs("Name") & "</TD>" & _
    "<TD ALIGN=CENTER><a target=_blank href=https://max.amc.washington.edu/lung/default.aspx?tab=demog&page=vbs/lung/patient/summary.asp&ID=" & patientId & "&MRN=" & MRN & "&app=lung>" & MRN & "</a></TD>" & _
    "<TD ALIGN=CENTER>" & rs("TxDate") & "</TD>" & _
    "<TD ALIGN=CENTER>" & ebvDon & "&nbsp;</TD>" & _
    "<TD ALIGN=CENTER>" & ebvRec & "&nbsp;</TD>" & _
    "<TD>" & getLabs("EBVQNR,EBQNR",165) & "&nbsp;</TD></TR>"
  End If
  rs.MoveNext
Loop
rs.Close
conn_max.Close
conn_mindu.Close
conn_mindh.Close
Response.Write "</TABLE></HTML>"

Function getEBVStatus()
  Dim resultu,resulth,resulte,labuDt,labhDt,labeDt,sql,rsm,rs1,result
  resultu = ""
  resulth = ""
  resulte = ""
  labuDt = "1/1/1900"
  labhDt = "1/1/1900"
  labeDt = "1/1/1900"
  sql = "SELECT b.collect_dttm,lab_result_txt=trim(t.lab_result_txt)" & _
  " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,mcode m,lab_result_txt t" & _
  " WHERE i1.id = '" & MRN & "'" & _
  " AND i1.ent_id = i2.ent_id" & _
  " AND i2.id = b.pat_no" & _
  " AND b.result_status not in ('P','X')" & _
  " AND b.pat_no = r.pat_no" & _
  " AND b.lab_batt_seq = r.lab_batt_seq" & _
  " AND r.test_mcode_seq = m.mcode_seq" & _
  " AND m.mcode = 'EBVIGG'" & _
  " AND r.pat_no = t.pat_no" & _
  " AND r.lab_result_seq = t.lab_result_seq" & _
  " AND t.lab_result_txt_order = 0" & _
  " AND t.note_no = 0" & _
  " ORDER BY b.collect_dttm desc"
  Set rsm = conn_mindu.Execute(sql)
  If Not rsm.EOF Then
    labuDt = rsm("collect_dttm")
    resultu = rsm("lab_result_txt")
  End If
  rsm.Close

  Set rsm = conn_mindh.Execute(sql)
  If Not rsm.EOF Then
    labhDt = rsm("collect_dttm")
    resulth = rsm("lab_result_txt")
  End If
  rsm.Close

  Set rs1 = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
  " FROM LabValues" & _
  " WHERE PatientID = " & patientId & _
  " AND LabNum = 71" & _
  " ORDER BY LabDate desc")
  If Not rs1.EOF Then
    labeDt = rs1("LabDate")
    resulte = rs1("LabValue")
  End If
  rs1.Close

  If CDate(labuDt) > CDate(labhDt) And CDate(labuDt) > CDate(labeDt) Then
    result = resultu
  ElseIf CDate(labhDt) > CDate(labuDt) And CDate(labhDt) > CDate(labeDt) Then
    result = resulth
  Else
    result = resulte
  End If
  getEBVStatus = result
End Function

Function getLabs(mcode,labnum)
  Dim ttable,sqlSel,sqlFW,rs1,labs
  ttable = "##labs_" & Session("user_id") & "_" & Replace(Replace(Replace(Now(),"/","_"),":","_")," ","_")
  sqlSel = "SELECT DISTINCT b.collect_dttm,result=cast(r.result as varchar(20)),result_txt=trim(t.lab_result_txt)"
  sqlFW = " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r left join lab_result_txt t" & _
  " ON r.pat_no = t.pat_no" & _
  " AND r.lab_result_seq = t.lab_result_seq" & _
  " AND t.lab_result_txt_order = 0" & _
  " AND t.note_no = 0," & _
  " mcode m" & _
  " WHERE i1.id = '" & MRN & "'" & _
  " AND i1.ent_id = i2.ent_id" & _
  " AND i2.id = b.pat_no" & _
  " AND b.collect_dttm >= '" & rs("TxDate") & "'" & _
  " AND b.result_status not in ('P','X')" & _
  " AND b.pat_no = r.pat_no" & _
  " AND b.lab_batt_seq = r.lab_batt_seq" & _
  " AND r.test_mcode_seq = m.mcode_seq" & _
  " AND m.mcode in ('" & Replace(mcode,",","','") & "')"
  conn_mindu.Execute(sqlSel & " INTO " & ttable & sqlFW)

  Set rs1 = conn_mindh.Execute(sqlSel & sqlFW)
  Do Until rs1.EOF
    conn_mindu.Execute("INSERT INTO " & ttable & " values ('" & rs1(0) & "','" & rs1(1) & "','" & rs1(2) & "')")
    rs1.MoveNext
  Loop
  rs1.Close
  Set rs1 = Nothing

  Set rs1 = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
  " FROM LabValues" & _
  " WHERE PatientID = " & patientId & _
  " AND LabNum = " & labnum & _
  " AND LabDate >= '" & rs("TxDate") & "'" & _
  " ORDER BY LabDate desc")
  Do Until rs1.EOF
    conn_mindu.Execute("INSERT INTO " & ttable & " values ('" & rs1(0) & "','" & rs1(1) & "','')")
    rs1.MoveNext
  Loop
  rs1.Close
  Set rs1 = Nothing

  labs = ""
  Set rs1 = conn_mindu.Execute("SELECT * FROM " & ttable & " ORDER BY collect_dttm")
  Do Until rs1.EOF
    If Len(labs) > 0 Then labs = labs & "<br>"
    labs = labs & rs1("collect_dttm") & ": "
    If Len(rs1("result")) > 0 Then
      labs = labs & rs1("result")
    Else
      labs = labs & rs1("result_txt")
    End If
    rs1.MoveNext
  Loop
  rs1.Close
  Set rs1 = Nothing
  conn_mindu.Execute("DROP TABLE " & ttable)
  getLabs = labs
End Function
%>