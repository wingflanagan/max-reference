<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%LogAccess "kpl",""
Dim conn_max,rs,ofield
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Response.Write "<HTML><body bgcolor=white style='font:9pt Arial'><center><b>UWMC Transplant Program<br>" & Request("organ") & " Living Donors Missing MRN as of " & Date & "</b><p/>"&_
"<table border=1 cellpadding=2 cellspacing=0 style='font:9pt Arial'><tr bgcolor=lightyellow>"
Set rs = Server.CreateObject("ADODB.Recordset")
rs.Open "SELECT * FROM donorsWithoutMRNs"&_
" WHERE Organ = '" & Request("organ") & "'"&_
" AND Name not like 'Q%, Q%'"&_
" AND Name not like 'Test%, Test%'"&_
" ORDER BY PatientStatus desc,Name",conn_max,1,3
For Each ofield in rs.Fields
  If ofield.name <> "PatientID" And ofield.name <> "RecipientID" Then Response.Write "<td align=center><b>"&ofield.name&"</b></td>"
Next
Response.Write "</tr>"
Do While Not rs.EOF
  Response.Write "<tr>"
  For Each ofield in rs.Fields
    If ofield.name = "Name" Then
      Response.Write "<td><a target=_blank href=" & Session("max2Url") & "default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=" & rs("PatientID") & "&MRN=" & rs("MRN") & "&Donor=1>" & ofield.value & "</a></td>"
    ElseIf ofield.name = "RecipientMRN" Then
      Response.Write "<td align=center><a target=_blank href=" & Session("max2Url") & "default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=" & rs("RecipientID") & "&MRN=" & rs("RecipientMRN") & ">" & ofield.value & "</a></td>"
    ElseIf ofield.name <> "PatientID" And ofield.name <> "RecipientID" Then
      Response.Write "<td>" & ofield.value & "</td>"
    End If
  Next
  rs.MoveNext
  Response.Write "</tr>"
Loop
rs.Close
conn_max.Close
Response.Write "</table></center></body></html>"
%>