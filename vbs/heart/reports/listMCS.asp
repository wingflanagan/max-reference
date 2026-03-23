<%
Option Explicit
Server.ScriptTimeout=600
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"

Dim conn_max,conn_mind,conn_mindh,rs,rs1,attendings,pt,ptDt,ptVl,inr,inrDt,inrVl,ptinr,cnt,oddColor,evnColor,bgColor
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")
%>
<html>
<head>
<title>MAX Active MCS Patient List</title>
<style type="text/css">
table { page-break-inside:auto }
thead { display:table-header-group }
tr    { page-break-inside:avoid; page-break-after:auto }
</style>
</head>
<body bgcolor=white style='font:10pt Arial'>
<center>
<font size=3><b>Active MCS Patient List as of <%=Now()%></b></font>
<%If Request("ex") <> 1 Then Response.Write "<br><a href=" & Chr(34) & "listMCS.asp?sortBy="&Request("sortBy")&"&ex=1" & Chr(34) & "><font size=1 color=blue>Export to Excel</font></a>"%>
</font>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
<thead>
<tr bgcolor=lightyellow><td></td><td align=center><b>Name</td><td align=center><b>MRN</td><td align=center><b>Referred</td><td align=center><b>Status</td>
<td align=center><b>Attending</td><td align=center><b>PT / INR</td><td align=center><b>Device</td><td align=center><b>Implanted</td></tr>
</thead>
<%
Set rs = conn_max.Execute("SELECT PatientName=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HeartPatientStatus,w.ReferralID,w.ReferralDate,p.ImplantDate,p.MechSptDevice,p.InotropicSupport" & _
" FROM PatientDemographic d," & _
" WorkupHeart w," & _
" PreTxHeartClinical p" & _
" WHERE d.HeartPatient = 1" & _
" AND d.HeartPatientStatus not like '%Denied%'" & _
" AND d.HeartPatientStatus not like '%Died%'" & _
" AND d.HeartPatientStatus not in ('Deferred','Not a Candidate','Transferred to Another Center','Withdrew')" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID)" & _
" AND w.ReferralID = p.ReferralID" & _
" AND isnull(p.ImplantDate,'1/1/1900') != '1/1/1900'" & _
" AND NOT EXISTS (SELECT * From HeartTransplants t WHERE p.ReferralID = t.ReferralID)" & _
" ORDER BY " & Request("sortBy"))
Do While Not rs.EOF
  cnt = cnt + 1
  attendings = ""
  Set rs1 = conn_max.Execute("SELECT Attending=b.LName+', '+b.FName" & _
  " FROM Providers a,Physicians b" & _
  " WHERE a.PatientID = " & rs("PatientID") & _
  " AND a.Attending = 1" & _
  " AND a.Inactive = 0" & _
  " AND a.PhysicianID = b.PhysicianID" & _
  " ORDER BY Attending")
  Do While Not rs1.EOF
    If Len(attendings) > 0 Then attendings = attendings & "<br>"
  	attendings = attendings & rs1("Attending")
    rs1.MoveNext
  Loop
  rs1.Close
  Set rs1 = Nothing
  ptDt = ""
  ptVl = ""
  inrDt = ""
  inrVl = ""
  pt = GetLab("PROPAT",19)
  inr = GetLab("PROINR",20)
  If Len(pt) > 0 Then
    ptDt = Mid(pt,1,InStr(pt,"|")-1)
    ptVl = Mid(pt,InStr(pt,"|")+1,Len(pt))
  End If
  If Len(inr) > 0 Then
    inrDt = Mid(inr,1,InStr(inr,"|")-1)
    inrVl = Mid(inr,InStr(inr,"|")+1,Len(inr))
  End If
  If ptDt = inrDt Then
    If ptVl = inrVl Then
      ptinr = ptDt & ": " & ptVl
    Else
      ptinr = ptDt & ": " & ptVl & " / " & inrVl
    End If
  Else
    ptinr = ptDt & ": " & ptVl & "<br>" & inrDt & ": " & inrVl
  End If
  Response.Write "<tr valign=top bgcolor=" & bgColor & "><td>" & cnt & "</td><td nowrap>" & rs("PatientName") & "</td>" & _
  "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/medHx.asp&Referral=" & rs("ReferralID") & "&ID=" & rs("PatientID") & "&MRN=" & rs("MRN")& ">" & rs("MRN") & "</a></td>" & _
  "<td>" & rs("ReferralDate") & "</td><td>" & rs("HeartPatientStatus") & "</td><td>" & attendings & "</td><td>" & ptinr & "</td><td>" & rs("MechSptDevice")
  If Len(rs("InotropicSupport")) > 0 Then Response.Write "; " & rs("InotropicSupport")
  Response.Write "</td><td>" & rs("ImplantDate") & "</td></tr>"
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

				Function GetLab(mcode,labnum)
					Dim mySql,rsl,resultu,resulth,resulte,labuDt,labhDt,labeDt
					labuDt = CDate("1/1/1900")
					labhDt = labuDt
					labeDt = labuDt

            		mySql = "SELECT DISTINCT b.collect_dttm,r.result,t.lab_result_txt" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r left join lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND lower(t.lab_result_txt) not like '%duplicate%'" & _
            		",mcode m" & _
            		" WHERE i1.id = '" & rs("MRN") & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND b.result_status = 'F'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq" & _
            		" AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
            		" ORDER BY b.collect_dttm desc"
            		Set rsl = conn_mind.Execute(mySql)
            		If Not rsl.EOF Then
                		labuDt = CDate(rsl("collect_dttm"))
                		If Len(rsl("result")) > 0 Then
                			resultu = rsl("result")
                		Else
                			resultu = rsl("lab_result_txt")
                		End If
                	End If
            		rsl.Close
					Set rsl = Nothing
            		Set rsl = conn_mindh.Execute(mySql)
            		If Not rsl.EOF Then
                		labhDt = CDate(rsl("collect_dttm"))
                		If Len(rsl("result")) > 0 Then
                			resulth = rsl("result")
                		Else
                			resulth = rsl("lab_result_txt")
                		End If
                	End If
            		rsl.Close
					Set rsl = Nothing
            		Set rsl = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		" FROM LabValues" & _
            		" WHERE PatientID = " & rs("PatientID") & _
            		" AND LabNum = " & labnum & _
            		" AND Len(LabValue) > 0" & _
            		" ORDER BY LabDate desc")
            		If Not rsl.EOF Then
                		labeDt = CDate(rsl(0))
                		resulte = rsl(1)
                	End If
            		rsl.Close
					Set rsl = Nothing

            		If labuDt > labhDt And labuDt > labeDt Then
            			GetLab = labuDt & "|" & resultu
            		ElseIf labhDt > labuDt And labhDt > labeDt Then
            			GetLab = labhDt & "|" & resulth
            		ElseIf Len(resulte) > 0 Then
            			GetLab = labeDt & "|" & resulte
            		Else
            			GetLab = ""
            		End If
				End Function
%>
</table>
</center>
</body>
</html>