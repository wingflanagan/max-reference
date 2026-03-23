<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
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
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd3
					Dim sql
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim objRS
					Dim Counter
                    Counter = 0
                    Dim EPTSAge
					Dim EPTSDiabetes
					Dim EPTSPriorTx
					Dim EPTSDialysis
					Dim EPTSRaw
					Dim EPTSScore
					Dim strSQL
					Dim conn_mind
					Dim MindRS
					
					'Set required variables
					adCmdText = 1
                    
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
   
                    
							
							%>
					
					
					
					
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Active Kidney Waiting List and CMV Ab Status as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
if Request.QueryString("ORD")="EPTS" then
strOpen = "Select * from max_adm.listMERCKStudy order by   EPTS  "
elseif len(Request.QueryString("ORD"))>0 then
strOpen = "Select * from max_adm.listMERCKStudy order by  "&Request.QueryString("ORD")&", EPTS "
Else
strOpen = "Select * from max_adm.listMERCKStudy order by ABO, EPTS "
End If
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</font></th>
<%For each ofield in objRS1.Fields%>
<th><a href="../reports/listMERCKStudy.asp?ORD=<%=ofield.name%>"><%=ofield.name%></a></th>

<%next%>
<th>Mind Lab Date</th>
<th>Mind CMVAb</th>
<%
Do while not objRS1.EOF


sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,b.specimen_type, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" &objRS1("U#")& "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVRES') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"
					
             Set MindRS = conn_mind.Execute(sql)
Counter = Counter+1
Response.write "<tr>"
Response.write "<td>"&Counter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
%>
<td><%If not MindRS.EOF then response.Write MindRS("collect_dttm")%>&nbsp;</td>
<td><%If not MindRS.EOF then response.Write MindRS("result_txt")%>&nbsp;</td></tr>
<%
MindRS.Close
Set MindRS = Nothing

objRS1.MoveNext
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                    conn_mind.Close
					Set conn_mind = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
