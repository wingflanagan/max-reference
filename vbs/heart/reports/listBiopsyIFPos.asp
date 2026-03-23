<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<body bgcolor=white style='font:10pt Arial'>
<center>
<b>UWMC Heart Transplant Program
<br>Positive Biopsy by IF
<br><%=Request("begDt")%> to <%=Request("endDt")%></b>
<%If Request("ex") <> 1 Then Response.Write "<br><a href='listBiopsyIFPos.asp?ex=1&begDt="&Request("begDt")&"&endDt="&Request("endDt")&"'><font size=1 color=blue>Export to Excel</font></a>"%>
<p/><table border=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>
<tr bgcolor=lightyellow><TD><B>Name</TD><TD><B>MRN</TD><TD><B>Biopsy</TD><TD><B>IF</TD></tr>
<%
Dim conn_max,rs,oddColor,evnColor,bgColor
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),d.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),b.BiopsyDt,b.BiopsyValue" & _
" FROM PatientDemographic d,HeartBiopsies b" & _
" WHERE d.LastName not like 'Zz%'" & _
" AND d.PatientID = b.PatientID" & _
" AND b.BiopsyCode = 'IF'" & _
" AND b.BiopsyValue like '%pos%'" & _
" AND b.BiopsyDt between '" & Request("begDt") & "' and '" & Request("endDt") & "'" & _
" AND b.BiopsyDt = (SELECT MAX(b1.BiopsyDt)" & _
" FROM HeartBiopsies b1" & _
" WHERE b.PatientID = b1.PatientID" & _
" AND b1.BiopsyCode = 'IF'" & _
" AND b1.BiopsyValue like '%pos%'" & _
" AND b1.BiopsyDt between '" & Request("begDt") & "' and '" & Request("endDt") & "')" & _
" ORDER BY Name")
Do Until rs.EOF
  Response.Write "<TR valign=top><TD>" & rs("Name") & "</TD>" & _
  "<TD><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=biop&page=biopsies.aspx&ID=" & rs("PatientID") & "&MRN=" & rs("MRN") & "&app=heart>" & rs("MRN") & "</a></TD>" & _
  "<TD>" & rs("BiopsyDt") & "</TD><TD>" & rs("BiopsyValue") & "</TD></TR>"
  rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</table>
</center>
</body>
</html>