<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/wlr.asp"-->
<%Server.ScriptTimeout=1200
If Request("ex") = 1 Then
  Response.ContentType = "application/vnd.ms-excel"
ElseIf Len(Request("process")) = 0 Then
  Response.Write "<script language=javascript>function doProcess(){location.replace('listWaitRisk.asp?process=1&rtype=" & Request("rtype") & "');}</script>" & _
  "<body onLoad='javascript:doProcess();return false'>" & _
  "<p align=center><font face=arial size=2 color=purple><b>Please wait...</b></font><br><br>" & _
  "<img src=/vbs/images/wait.gif></p></body>"
  Response.End
End If
Dim conn_max,conn_mindu,conn_mindh,rs,rs1,rptTable,cnt,oddColor,evnColor,bgColor
Function sqlStr(str)
  sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mindu = Server.CreateObject("ADODB.Connection")
conn_mindu.Open Session("conn_mind")
Set conn_mindh = Server.CreateObject("ADODB.Connection")
conn_mindh.Open Session("conn_mindh")
wlr Request("rtype"),0,0
%>
<html>
<head>
<style type="text/css">
table { page-break-inside:auto }
thead { display:table-header-group }
tr    { page-break-inside:avoid; page-break-after:auto }
</style>
</head>
<body bgcolor=white style='font:10pt Arial'><center>
<b>UWMC Heart Transplant Program<br>Waiting List Risks as of <%=Now()%></b>
<%If Request("ex") <> 1 Then Response.Write "<br><a href=listWaitRisk.asp?ex=1&rtype=" & Request("rtype") & "><font size=1 color=blue>Export to Excel</font></a>"%>
<p/><table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
<thead><tr bgcolor=lightyellow>
<td></td><td align=center><b>Name</td><td align=center><b>MRN</td><td align=center><b>Status</td><td align=center nowrap><font color=red><b>1 Yr Mortality<br>Tx Risk</td><td align=center><font color=red><b>Risk Total</td><td align=center>Diabetes Type</td>
<td align=center>Cigarette Use</td><td align=center>Malignancy</td><td align=center>Race</td><td align=center>Primary Diagnosis</td><td align=center>Age</td><td align=center>BMI</td>
<td align=center>Most Recent Serum Creatinine</td><td align=center>Dialysis Since Listing</td><td align=center>ECMO</td><td align=center>Medical Condition</td><td align=center>Pulmonary Wedge Pressure (mean)</td><td align=center>Previous Transplant</td>
<td align=center>Pulmonary Artery (Diastolic)</td><td align=center>Pulmonary Artery (Systolic)</td><td align=center>RVAD</td><td align=center>TAH</td><td align=center>Most Recent Total Bilirubin</td><td align=center>Transfusions Since Listing</td><td align=center>Ventilator</td><td align=center>Median Ischemia Time</td><td align=center>Average Donor</td></tr></thead>
<%
Set rs = conn_max.Execute("SELECT * FROM " & rptTable & " ORDER BY risk,Name")
Do While Not rs.EOF
  cnt = cnt + 1
  Response.Write "<tr valign=top bgcolor=" & bgColor & "><td align=center>" & cnt & "</td><td align=center>" & rs("Name") & "</td>" & _
  "<td><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/medHx.asp&Referral=" & rs("ReferralID") & "&ID=" & rs("PatientID") & "&MRN=" & rs("MRN")& ">" & rs("MRN") & "</a></td>" & _
  "<td align=center nowrap>" & rs("Status") & "</td><td align=center><font color=red><b>" & Round(rs("risk"),11) & "</td>" & rs("rvr") & "</tr>"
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
%>
</table>
</center>
</body>
</html>