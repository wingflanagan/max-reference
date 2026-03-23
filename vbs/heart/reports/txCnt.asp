<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
Dim conn_max,rs,pTxYear,rn,addr,cnt,tcnt
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
%>
<html>
<head>
<title>Heart Transplants</title>
</head>
<body bgcolor=white style='font:10pt Arial'>
<center>
<p><b>Heart Transplants as of <%=Now()%></b>
<%If Request("ex") <> 1 Then Response.Write "<br><a href=txCnt.asp?ex=1><font size=1 color=blue>Export to Excel</font></a>"%>
</p><TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'><TR bgcolor=lightyellow><TD align=center>Tx</TD><TD align=center>Name</TD><TD align=center>MRN</TD><TD align=center>High Risk</TD>
<TD align=center>Home Phone</TD><TD align=center>Work Phone</TD><TD align=center>Tx Cardiologist</TD><TD align=center>RN</TD><TD align=center>Address</TD><TD align=center>DOB</TD><TD align=center>Count</TD></TR>
<%
Set rs = conn_max.Execute("SELECT distinct PatName=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HomePhone,d.WorkPhone,d.Address,d.Address2,d.City,d.State,d.Zip,d.DOB" & _
",w.ReferralID,a.Name,e.EmployFName,e.EmployLName,TxYear=DatePart(yy,t.TxDate),t.TxDate,t.TxID,t.LHighRiskDonorViral" & _
" FROM PatientDemographic d" & _
",WorkupHeart w" & _
" LEFT JOIN HeartAttendings a ON w.SurgeonUPIN = a.UPIN" & _
" LEFT JOIN HeartEmployees e ON w.NurseCoordID = e.EmployeeID" & _
",HeartTransplants t" & _
" WHERE d.HeartPatient = 1" & _
" AND d.PatientType != 'Outside Tx'" & _
" AND d.LastName not like 'zz%'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = t.ReferralID" & _
" ORDER BY TxYear desc,t.TxDate")
Do Until rs.EOF
  If Len(rs("EmployLName")) > 0 Then
    rn = Mid(rs("EmployFName"),1,1) & Mid(rs("EmployLName"),1,1)
  Else
    rn = ""
  End If
  addr = rs("Address")
  If Len(rs("Address2")) > 0 Then addr = addr & ", " & rs("Address2")
  addr = addr & ", " & rs("City") & ", " & rs("State") & " " & rs("Zip")
  If rs("TxYear") <> pTxYear Then
    Response.Write "<TR><TD colspan=11 align=center><b>" & rs("TxYear") & "</TD></TR>"
    cnt = 1
  End If
  Response.Write "<TR><TD>" & rs("TxDate") & "</TD><TD>" & rs("PatName") & "</TD>" & _
  "<TD><a target=_blank href=" & Session("max2Url") & "heart/default.aspx?tab=tx&page=vbs/heart/transplant/logistic.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
  "<TD align=center>" & rs("LHighRiskDonorViral") & "</TD><TD>" & rs("HomePhone") & "</TD><TD>" & rs("WorkPhone") & "</TD><TD>" & rs("Name") & "</TD><TD align=center>" & rn & "</TD><TD>" & addr & "</TD><TD>" & rs("DOB") & "</TD>" & _
  "<TD align=center>" & cnt & "</TD></TR>"
  pTxYear = rs("TxYear")
  cnt = cnt + 1
  tcnt = tcnt + 1
  rs.MoveNext
Loop
rs.Close
conn_max.Close
Response.Write "<TR><TD colspan=11 align=center><b>Grand Total: " & tcnt & "</TD></TR></TABLE></HTML>"
%>