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
Dim app,conn_max,conn_mind,rs,rsm,mindTable,sql,clinic,cnt,i

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
%>
<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of Post Transplant Patients and COVID-19 Vaccine Study (clinic appoint. within the next 3 months)</b></font></td>
					</tr>
			</table>

<br>Post Kidney and Liver Transplant Patients out over 6 Months
<br>
<table border=1 cellpadding="0" cellspacing="0" width="100%">

<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></th>
<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
<th bgcolor="#dbdbdb"><font size="-1">Organ</font></th>
<th bgcolor="#dbdbdb"><font size="-1">TxDate</font></th>
<th bgcolor="#dbdbdb"><font size="-1">Last COVID-19 Vaccine Date</font></th>
<th bgcolor="#dbdbdb"><font size="-1">Next Appoint</font></th>

<%
    cnt = now()-1
    
  	sql = "SELECT *  FROM max_adm.qIDReviewCovidVaccineFU " 
    Set rs = conn_max.Execute(sql)
Do while not rs.EOF
	Set rsm = conn_mind.Execute("SELECT apptDt=min(appt_start_dttm)" & _
    " FROM appt_sch" & _
    " WHERE pat_no = 'U" & replace(rs("HospitalNum"),"-","") & "'" & _
    " AND appt_start_dttm between '"&cnt&"' and dateadd(d,92,'"&cnt&"')" & _
    " AND appt_poc in ('545','535','565')" & _
    " AND rev_status = 'A'" & _
    " AND appt_status = 'SCH'")
   
    If Len(rsm("apptDt")) > 0 Then
        %>
        
        <tr>
       
        <td align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/Patient/Summary.asp&ID=<%=rs("PatientID")%>&MRN=U<%=Replace(rs("HospitalNum"),"-","")%>><%=rs("PatientName")%></a></td>
       
        <td align="center" width="14%"><font size="-2"><%=rs("HospitalNum")%></font>&nbsp;</td>
		<td align="center" width="14%"><font size="-2"><%=rs("Organ")%></font>&nbsp;</td>
		<td align="center" width="14%"><font size="-2"><%=rs("TxDate")%></font>&nbsp;</td>
        <td align="center" width="14%"><font size="-2"><%if len(rs("VaccineDate"))>0 then response.write FormatDateTime(rs("VaccineDate"),2)&" "&rs("Immuniz")%></font>&nbsp;</td>
        <td align="center" width="14%"><font size="-2"><%=rsm("apptDt")%></font>&nbsp;</td>
            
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