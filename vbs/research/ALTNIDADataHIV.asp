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
					Dim objRS4
					Dim objCmd
					Dim ifield
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim ObjRS3
					Dim adText
					Dim Counter
					Dim conn_tatyana
					Dim maxlabsdate
					Dim MRN
					Dim sql
					Dim sql1
					Dim sql2
					Dim mindRS
					Dim mindRS1
					Dim mindRS2
					Dim maxOrigin
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
				

				

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>



<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Laboratory Results</font></center>
						<center><font size=+1>Mind Lab Data as of <%=Date%> </font></center>
						<br>
						<br>


<%

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from viewAjitQuery order by TxDate", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>Lastname</th>
	<th>FirstName</th>
	<th>U#</th>
	<th>Organ</th>
	<th>TxDate</th>
	<th>LabDate</th>
	<th>HIV</th>
	

	
<%Do while not objRS1.EOF


                    'Find the last Labs date 

				
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

				
		sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,b.specimen_type, result=isnull(r.result,''),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND ((t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%None detected%'" & _
            		" AND t.lab_result_txt not like '%Nonreactive%'" & _
            		" AND t.lab_result_txt not like '%Not detected%'" & _
            		" AND t.lab_result_txt not like '%NO EVIDENCE%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%') OR (t.lab_result_txt is null))" & _
            		" AND b.collect_dttm <='"&objRS1("Txdate")&"' "& _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('HQRR','HRRSLT','HAGAB','H12ER','H1TNAR','HIV1A','HIV2A','HRTRES') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"
            		
          
            		
					
             Set MindRS = conn_mind.Execute(sql)
            
	Do while not MindRS.EOF %>
		<tr><td><%=objRS1("LastName")%></td>
		    <td><%=objRS1("FirstName")%></td>
			<td><%=MRN%></td>
			<td>Lung</td>
			<td><%=objRS1("TxDate")%></td>
		    <td><%=MindRS("collect_dttm")%></td>
			<td><%=MindRS("code") &": "&MindRS("result") &" "&MindRS("test_units")&"; "&MindRS("result_txt")&" "&MindRS("test_units")%></td>
				
		</tr>
<%	
MindRS.MoveNext
Loop

 MindRS.Close
 Set MindRS = Nothing

 

objRS1.MoveNext
Loop%>
</table>


<%objRS1.Close
Set objRS1 = Nothing

					conn_mind.Close
					Set conn_mind = Nothing
				
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>