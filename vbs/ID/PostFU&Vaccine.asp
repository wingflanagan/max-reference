<%Option Explicit%>
<html>
<head>
<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
<meta name="generator" content="Adobe GoLive 4">
<title>MAX Report</title>
<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
</head>
<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
<p>
<%
Dim app,conn_max,conn_mind,rs,rsm,mindTable,sql,clinic,cnt

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
%>
<center><font size=+2>UWMC Transplant Program</font></center>
<center><font size=+2>List of Follow-up Visits Scheduled Within a Week </font></center>
<br><br>
<table border=1 cellpadding="0" cellspacing="0" width="100%">

<th>PatientName</th>
<th>HospitalNum</th>
<th>VisitDate</th>
<%
    cnt = getdate()
    
  	sql = "SELECT *  FROM max_adm.qIDReviewVaccineFU " 
    Set rs = conn_max.Execute(sql)
Do while not rs.EOF
	Set rsm = conn_mind.Execute("SELECT apptDt=min(appt_start_dttm)" & _
    " FROM appt_sch" & _
    " WHERE pat_no = 'U" & replace(rs("HospitalNum"),"-","") & "'" & _
    " AND appt_start_dttm between cnt and dateadd(d,1,cnt)" & _
    " AND appt_poc in ('545','535','565','19026')" & _
    " AND rev_status = 'A'" & _
    " AND appt_status = 'SCH'")
    If Len(rsm("apptDt")) > 0 Then
        cnt = cnt+1%>
        <tr>
        <td><%=rs("Name") %></td>
        <td><%=rs("HospitalNum") %></td>
        <td><%=rsm("apptDt")%></td>
        </tr>
    <%End If
    rsm.Close
    Set rsm = Nothing
    rs.MoveNext
Loop
rs.Close
Set rs = Nothing

conn_max.Close
Set conn_max = Nothing
conn_mind.Close
Set conn_mind = Nothing
%>
</table>

</p>
</body>
</html>