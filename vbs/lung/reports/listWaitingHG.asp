<%Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
<head>
<style type="text/css">
table { page-break-inside:auto }
thead { display:table-header-group }
tr    { page-break-inside:avoid; page-break-after:auto }
</style>
</head>
<body bgcolor=white style="font:10pt Arial">
<center><b>UW Medicine Lung Pre-Transplant Program
<br><%=Request.Form("txtStatus")%> Patients on Waiting List by Dx Height Group as of <%=Date%></b>
<%If Request("ex") <> 1 Then Response.Write "<br><a href='listWaitingHG.asp?ex=1'></b><font size=1 color=blue>Export to Excel</font></a>"%>
<p/><table border=1 CELLPADDING=2 CELLSPACING=0 style="font:8pt Arial">
<thead><tr>
<td><b>ABO</td><td><b>Name</td><td><b>MRN</td><td><b>Height Group</td><td><b>Group Height</td><td><b>Actual Height</td>
<td><b>LAS</td><td><b>Listed</td><td><b>Age</td><td><b>Tx</td><td><b>Dx</td><td><b>Dx Group</td>
</tr></thead>
<%
Dim conn_max,ttable,rs,gh,ghg,gho,MRN,pGHG
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

ttable = "##" & Session("user_id") & "_" & Replace(Replace(Replace(Now(),"/","_"),":","_")," ","_")
conn_max.Execute("CREATE TABLE " & ttable & " (PatientID int not null primary key,GH float,GHG varchar(10),GHO int)")

Set rs = conn_max.Execute("SELECT w.PatientID,GH=w.cmHeight+d.HGd" & _
" FROM LungWaiting w,LungDiagnosis d" & _
" WHERE w.Status = 'Activated'" & _
" AND w.StopDate is null" & _
" AND w.PrimDx = d.LDx")
Do While Not rs.EOF
  gh = rs("GH")
  If gh < 150 Then
    ghg = "<150"
    gho = 1
  ElseIf gh < 160 Then
    ghg = "150-159.9"
    gho = 2
  ElseIf gh < 170 Then
    ghg = "160-169.9"
    gho = 3
  ElseIf gh < 180 Then
    ghg = "170-179.9"
    gho = 4
  ElseIf gh < 190 Then
    ghg = "180-189.9"
    gho = 5
  ElseIf gh >= 190 Then
    ghg = ">=190"
    gho = 6
  End If
  conn_max.Execute("INSERT INTO " & ttable & " VALUES (" & rs(0) & "," & rs(1) & ",'" & ghg & "'," & gho & ")")
  rs.MoveNext
Loop
rs.Close
Set rs = conn_max.Execute("SELECT w.*,t.*,HG=isnull(d.HG,'None'),c.OrganSubType" & _
" FROM LungWaiting w" & _
" LEFT JOIN " & ttable & " t ON w.PatientID = t.PatientID" & _
" LEFT JOIN LungDiagnosis d ON w.PrimDx = d.LDx" & _
" LEFT JOIN LungCommitteeConf c ON w.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM LungCommitteeConf c1 WHERE c1.ReferralID = c.ReferralID)" & _
" WHERE w.Status = 'Activated'" & _
" AND w.StopDate is null" & _
" ORDER BY w.ABO,t.GHO,convert(float,ltrim(rtrim(w.LASScore))) desc")
Do While Not rs.EOF
  MRN = "U"&Replace(rs("HospitalNum"),"-","")
  If rs("GHG") <> pGHG Then Response.Write "<tr><td></td><td></td><td></td><td><b>"&rs("GHG")&"</td><td></td><td></td><td></td><td></td><td></td><td></td><td></td><td></td></tr>"
  Response.Write "<tr><td>"&rs("ABO")&"</td><td>"&rs("PatientName")&"</td><td><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=pretx&page=vbs/lung/pre-tx/medHx.asp&Referral=" & rs("ReferralID") & "&ID=" & rs("PatientID") & "&MRN=" & MRN & ">" & MRN & "</a></td>" & _
  "<td>"&rs("GHG")&"</td><td>"&rs("GH")&"</td><td>"&rs("cmHeight")&"</td><td>"&rs("LASScore")&"</td><td>"&rs("FirstListed")&"</td><td>"&Int((Date()-rs("DOB"))/365.25)&"</td><td>"&rs("OrganSubType")&"</td>" & _
  "<td>"&getDx(rs("PrimDx"),rs("PrimDxSpecify"),rs("iipAIP"),rs("iipBOOP"),rs("iipDIP"),rs("iipIPF"),rs("iipNIP"),rs("iipLIP"),rs("iipRB"))&"</td><td>"&rs("HG")&"</td></tr>"
  pGHG = rs("GHG")
  rs.MoveNext
Loop
rs.Close
conn_max.Execute("DROP TABLE " & ttable)
conn_max.Close
%>
</table>
</center>
</body>
</html>