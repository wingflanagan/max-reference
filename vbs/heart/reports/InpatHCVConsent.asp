<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
Dim conn_max,conn_mind,rs,rs1,sql,inpTable,cirrhosis,chk,oddColor,evnColor,bgColor
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
%>
<html>
<body bgcolor=white style='font:10pt Arial'><center>
<b>UWMC Heart Pre Transplant Program<br>Inpatient HCV Consent List<br><%=Now()%></b><p/>
<form action="InpatHCVConsent.asp?update=1" method=post>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>
<tr bgcolor=lightyellow><td align=center><b>Name</td><td align=center><b>MRN</td><td align=center><b>Admitted</td><td align=center><b>Unit</td><td align=center><b>Room</td><td align=center><b>Listed</td><td align=center><b>Organ</td>
<td align=center><b>Liver Screening</td><td align=center><b>HCV Med Allergy</td><td align=center><b>Cirrhosis Dx</td><td align=center><b>Hepatology Consult</td><td align=center><b>Palliative Care Consult</td><td align=center><b>ID Consult</td></tr>
<%
sql = "SELECT PatientName=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HCVMedsAllergy,w.ReferralID,w.Organ" & _
",p.LiverScreening,p.HepConsult,p.PalliativeConsult,IDConsult=isnull(p.IDConsult,0),f.FirstListed" & _
" FROM PatientDemographic d" & _
",WorkupHeart w" & _
",PreTxHeartClinical p" & _
",max_adm.qHeartFirstListed f" & _
" WHERE d.HeartPatient = 1" & _
" AND d.HeartPatientStatus in ('Active - Heart List','Status 7')" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID AND w1.Status != 'Inactive')" & _
" AND w.ReferralID = p.ReferralID" & _
" AND isnull(p.HepConsent,'') = ''" & _
" AND p.ReferralID = f.ReferralID"
inpTable = "##loc_"&Session("user_id")&"_"&DatePart("h",Now())&"_"&DatePart("n",Now())&"_"&DatePart("s",Now())
conn_max.Execute("CREATE TABLE " & inpTable & " (PatientID int,admitDt datetime,unit varchar(10),room varchar(10))")
Set rs = conn_max.Execute(sql)
Do While Not rs.EOF
  Set rs1 = conn_mind.Execute("SELECT i.sv_dt,trim(t.unit_cd),trim(t.room_no)" & _
  " FROM sv_ip i,sv s,transfer t" & _
  " WHERE i.pat_no = '" & rs("MRN") & "'" & _
  " AND isnull(i.disch_dt,'') = ''" & _
  " AND i.pat_no = s.pat_no" & _
  " AND i.sv_seq = s.sv_seq" & _
  " AND s.pat_no = t.pat_no" & _
  " AND s.sv_seq = t.sv_seq" & _
  " AND isnull(t.eff_thru_dttm,'') = ''" & _
  " AND t.last_trans = 'y'")
  If Not rs1.EOF Then conn_max.Execute("INSERT INTO " & inpTable & " VALUES (" & rs("PatientID") & ",'" & rs1(0) & "','" & rs1(1) & "','" & rs1(2) & "')")
  rs1.Close
  rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Execute("CREATE UNIQUE INDEX " & inpTable & "_idx ON " & inpTable & " (PatientID)")
sql = Replace(sql,"f.FirstListed","f.FirstListed,i.admitDt,i.unit,i.room")
sql = Replace(sql,"Demographic d","Demographic d INNER JOIN " & inpTable & " i ON d.PatientID = i.PatientID")
sql = sql & " ORDER BY i.admitDt desc,PatientName"
If Request("update") = 1 Then
  Set rs = conn_max.Execute(sql)
  Do While Not rs.EOF
    conn_max.Execute("UPDATE PatientDemographic SET" & _
    " HCVMedsAllergy = '"&Request("HCVMedsAllergy"&rs("PatientID"))&"'" & _
    " WHERE PatientID = " & rs("PatientID"))
    conn_max.Execute("UPDATE PreTxHeartClinical SET" & _
    " LiverScreening = '"&Request("LiverScreening"&rs("ReferralID"))&"'" & _
    ",HepConsult = '"&Request("HepConsult"&rs("ReferralID"))&"'" & _
    ",PalliativeConsult = '"&Request("PalliativeConsult"&rs("ReferralID"))&"'" & _
    ",IDConsult = '"&Request("IDConsult"&rs("ReferralID"))&"'" & _
    " WHERE ReferralID = " & rs("ReferralID"))
    If Request("IDConsult"&rs("ReferralID")) And Not Request("oldIDConsult"&rs("ReferralID")) Then
	  sendMail Session("user_id")&"@uw.edu","tx_id@uw.edu",Session("user_id")&"@uw.edu","Chart has been reviewed for " & rs("PatientName") & " (" & rs("MRN") & ")","Chart has been reviewed for " & rs("PatientName") & " (" & rs("MRN") & ").  Please consult for HCV First Consent while inpatient."
    End If
    rs.MoveNext
  Loop
  rs.Close
  Set rs = Nothing
End If
Set rs = conn_max.Execute(sql)
Do While Not rs.EOF
  cirrhosis = "No"
  Set rs1 = conn_mind.Execute("SELECT trim(m.mcode_label)" & _
  " FROM sv_find f,mcode m" & _
  " WHERE f.pat_no = '" & rs("MRN") & "'" & _
  " AND convert(date,f.sv_dt) >= '" & rs("admitDt") & "'" & _
  " AND f.mcode = m.mcode" & _
  " AND f.mcode_origin = m.mcode_origin" & _
  " AND lower(m.mcode_label) like '%cirrhosis%'" & _
  " ORDER BY sv_dt desc")
  If Not rs1.EOF Then cirrhosis = rs1(0)
  rs1.Close
  Response.Write "<tr valign=top bgcolor=" & bgColor & "><td>" & rs("PatientName") & "</td>" & _
  "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/medHx.asp&Referral=" & rs("ReferralID") & "&ID=" & rs("PatientID") & "&MRN=" & rs("MRN")& ">" & rs("MRN") & "</a></td>" & _
  "<td>" & rs("admitDt") & "</td><td>" & rs("unit") & "</td><td>" & rs("room") & "</td><td>" & rs("FirstListed") & "</td><td>" & rs("Organ") & "</td><td align=center>" & chkBox("LiverScreening",rs("ReferralID")) & "</td>" & _
  "<td align=center>" & chkBox("HCVMedsAllergy",rs("PatientID")) & "</td><td align=center>" & cirrhosis & "</td><td align=center>" & chkBox("HepConsult",rs("ReferralID")) & "</td>" & _
  "<td align=center>" & chkBox("PalliativeConsult",rs("ReferralID")) & "</td><td align=center>" & chkBox("IDConsult",rs("ReferralID")) & "<input type=hidden name=oldIDConsult" & rs("ReferralID") & " value=" & rs("IDConsult") & "></td></tr>"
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

Function chkBox(name,id)
  If rs(name) Then
    chk = " checked"
  Else
    chk = ""
  End If
  chkBox = "<input type=checkbox name=" & name & id & " value=1" & chk & ">"
End Function
%>
</table>
<input type=submit value=Save>
<%If Request("update") = 1 Then Response.Write " <font color=purple><b>Save Successful!"%>
</form>
</center>
</body>
</html>