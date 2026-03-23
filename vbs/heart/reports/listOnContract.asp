<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><font face=arial size=4>UWMC Heart Transplant Program<br>
<font size=3><b>Patients On Contract <%=Date%></b></font>
<%If Request("ex") <> 1 Then Response.Write "<br><a href=listOnContract.asp?ex=1><font size=1 color=blue>Export to Excel</font></a>"%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
<tr bgcolor=lightyellow>
<%
Dim conn_max,conn_mindu,conn_mindh,rs,rs1,field,MRN,comments,oddColor,evnColor,bgColor

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.connection")
conn_mindu.Open = Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.connection")
conn_mindh.Open = Session("conn_mindh")
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor

Set rs = conn_max.Execute("SELECT 'Patient Name'=LastName + ', ' + FirstName + ' ' + isnull(MiddleName,''),MRN='U'+Replace(HospitalNum,'-','')" & _
",PatientID,Contract=Flag,'Contract Start'=FlagStartDate,'Contract End'=FlagEndDate,'SW Note Date'=SWNoteDt" & _
" FROM PatientDemographic" & _
" WHERE HeartPatient = 1" & _
" AND HeartPatientStatus not like 'Died%'" & _
" AND (Flag like '%complian%' Or Flag like '%contract%' Or Flag like '%dependenc%' Or Flag like '%substance%')" & _
" AND FlagStartDate is not null" & _
" AND isnull(FlagEndDate,'12/31/9999') >= getdate()" & _
" ORDER BY 'Patient Name'")
For each field in rs.Fields
  If field.name <> "PatientID" Then
    Response.Write "<td nowrap><b>" & field.name & "</td>"
  End If
Next
Response.Write "<td><b>Nicotine and Cotinine, URN</td><td><b>Standard Drug Screen, URN</td><td><b>Comments</td></tr>"
Do While Not rs.EOF
  Response.Write "<tr valign=top bgcolor=" & bgColor & ">"
  For each field in rs.Fields
    If field.name = "MRN" Then
      MRN = field.value
      Response.Write "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=demog&page=vbs/heart/patient/demographic.asp&ID=" & rs("PatientID") & "&MRN=" & field.value & ">" & field.value & "</a></td>"
    ElseIf field.name <> "PatientID" Then
      Response.Write "<td>" & field.value & "&nbsp;</td>"
    End If
  Next
  Response.Write "<td>" & getLabs("UNICOT") & "&nbsp;</td><td>" & getLabs("UDRSS") & "&nbsp;</td>"
  Set rs1 = conn_max.Execute("SELECT isnull(AntibioRegimt,'') FROM PreTxHeartClinical WHERE PatientID = " & rs("PatientID") & " ORDER BY ReferralID desc")
  If Not rs1.EOF Then
    comments = Replace(rs1(0),vbcrlf,"<br>")
  Else
    comments = ""
  End If
  rs1.Close
  Set rs1 = Nothing
  Response.Write "<td>" & comments & "&nbsp;</td></tr>"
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
conn_mindu.Close
Set conn_mindu = Nothing
conn_mindh.Close
Set conn_mindh = Nothing

Function getLabs(mcode)
	Dim rs1,cnt,lab,labs
    Set rs1 = conn_max.Execute("SELECT TestCode" & _
    " FROM LabBattCode" & _
    " WHERE BattCode = '" & mcode & "'" & _
    " ORDER BY TestLabel")
	Do While Not rs1.EOF
		lab = getLab(rs1(0))
		If Len(lab) > 0 Then
			If cnt > 0 Then labs = labs & "<br>"
			labs = labs & lab
			cnt = cnt + 1
		End If
		rs1.MoveNext
	Loop
    rs1.Close
	Set rs1 = Nothing
	getLabs = labs
End Function

Function getLab(mcode)
	Dim sql,rs2,labuDt,labuLabel,labuVal,labhDt,labhLabel,labhVal
	labuDt = CDate("1/1/1900")
	labhDt = labuDt
    sql = "SELECT DISTINCT b.collect_dttm,m.mcode_label,t.lab_result_txt" & _
    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,mcode m,lab_result_txt t" & _
    " WHERE i1.id = '" & MRN & "'" & _
    " AND i1.ent_id = i2.ent_id" & _
    " AND i2.id = b.pat_no" & _
    " AND b.result_status = 'F'" & _
    " AND b.pat_no = r.pat_no" & _
    " AND b.lab_batt_seq = r.lab_batt_seq" & _
    " AND r.test_mcode_seq = m.mcode_seq" & _
    " AND m.mcode = '" & mcode & "'" & _
    " AND r.pat_no = t.pat_no" & _
    " AND r.lab_result_seq = t.lab_result_seq" & _
    " AND t.lab_result_txt not like '%presumptive%'" & _
    " AND t.lab_result_txt_order = 0" & _
    " AND t.note_no = 0" & _
    " ORDER BY b.collect_dttm desc"
    Set rs2 = conn_mindu.Execute(sql)
    If Not rs2.EOF Then
        If Instr(LCase(rs2("lab_result_txt")),"positive") > 0 Then
        	labuDt = rs2("collect_dttm")
        	labuLabel = rs2("mcode_label")
        	labuVal = rs2("lab_result_txt")
        End If
    End If
    rs2.Close
	Set rs2 = Nothing
    Set rs2 = conn_mindh.Execute(sql)
    If Not rs2.EOF Then
        If Instr(LCase(rs2("lab_result_txt")),"positive") > 0 Then
        	labhDt = rs2("collect_dttm")
        	labhLabel = rs2("mcode_label")
        	labhVal = rs2("lab_result_txt")
        End If
    End If
    rs2.Close
	Set rs2 = Nothing
    If labuDt > labhDt Then
    	getLab = "<b>" & labuDt & ": " & labuLabel & " -</b> " & labuVal
    ElseIf labhDt > labuDt Then
    	getLab = "<b>" & labhDt & ": " & labhLabel & " -</b> " & labhVal
    End If
End Function
%>
</table>
</center>
</body>
</html>