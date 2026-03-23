<%Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white style='font:10pt Arial'><center>
<%Dim conn_max,rs,title,sqln,cnt
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
If Len(Request("rn")) > 0 Then
	sqln = " AND e.EmployFName+' '+e.EmployLName = '" & Request("rn") & "'"
	title = Request("rn") & " Active Post Tx List"
Else
	title = "Active Post Tx List by Nurse Coordinator"
End If%>
<p><b>UWMC Heart Transplant Program<br><%=title%></b>
<%If Request("ex") <> 1 Then Response.Write "<br><a href='listPostTxNC.asp?ex=1&rn="&Request("rn")&"'><font size=1 color=blue>Export to Excel</font></a>"%>
</p><TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>
<TR bgcolor=lightyellow><TD></TD><TD><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>RN</TD><TD ALIGN=CENTER><B>Attending</TD><TD ALIGN=CENTER><B>Tx Date</TD></TR>
<%Set rs = conn_max.Execute("SELECT DISTINCT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),Attending=a.Name,RN=e.EmployFName+' '+e.EmployLName,t.*" & _
" FROM PatientDemographic d" & _
",WorkupHeart w LEFT JOIN HeartAttendings a ON w.SurgeonUPIN = a.UPIN" & _
",HeartEmployees e " & _
",HeartTransplants t" & _
" WHERE d.HeartPatient = 1" & _
" AND d.LastName not like 'zz%'" & _
" AND d.HeartPatientStatus not like '%Died%'" & _
" AND d.HeartPatientStatus != 'Transferred to Another Center'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.NurseCoordID = e.EmployeeID" & sqln & _
" AND w.ReferralID = t.ReferralID" & _
" ORDER BY RN,Name")
Do Until rs.EOF
	cnt = cnt + 1
	Response.Write "<TR><TD ALIGN=CENTER>" & cnt & "</TD><TD>" & rs("Name") & "</TD>" & _
	"<TD><a target=_blank href="&Session("max2Url")&"heart/default.aspx?tab=tx&page=vbs/heart/transplant/logistic.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
    "<TD>" & rs("RN") & "</TD><TD>" & rs("Attending") & "</TD><TD>" & rs("TxDate") & "</TD></TR>"
  	rs.MoveNext
Loop
rs.Close
conn_max.Close
Response.Write "</TABLE></CENTER></HTML>"
%>