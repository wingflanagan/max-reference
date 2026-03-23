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
					Dim mindRS
					Dim mindRS1
					Dim maxOrigin
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim result
					Dim labdate
					Dim testname

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mindh")
					

				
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
objRS1.Open "Select * from max_adm.viewAjitRenalBx200 ", oConn,1,3
	
%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	<th>LastnameName</th>
	<th>FName</th>
	<th>U</th>
	<th>Gender</th>
	<th>DOB</th>
	<th>TXDate</th>
	<th>TxType</th>
	<th>BxDate</th>
	<th>LabDate</th>
	<th>Lab</th>
	<th>LabValue</th>

	
<%Do while not objRS1.EOF


                    'Find the last Labs date 
					
                	result=""
                	labdate=""
                	
                     MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
                    
                    
			            sql = "SELECT DISTINCT code=trim(m.mcode),test_units,m.mcode_label, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm > '"&objRS1("TxDate")&"' " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('BKVQNR','UBKQNR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm "
					
					
                	    Set MindRS = conn_mind.Execute(sql)
                	    
		        Do while not MindRS.EOF
		
		                
					     result=""
                	    labdate=""		  
                	    testname=""
					  
					     If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")
					     labdate = MindRS("collect_dttm") 
					     testname = MindRS("code") 
					     ElseIf Len(MindRS("result_txt")) > 0 Then
					        result = MindRS("result_txt")
					        labdate = MindRS("collect_dttm") 
					         testname = MindRS("code") 
					        If IsNumeric(result) Then
					         result = Round(result,2)&" "&MindRS("test_units")
					         labdate = MindRS("collect_dttm") 
					          testname = MindRS("code") 
					        End If
					     End If
					    
					    
					    
					   
		 %>
		<tr>
			<td><%=objRS1("Lastname")%></td>
			<td><%=objRS1("Firstname")%></td>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("Gender")%></td>
			<td><%=objRS1("DOB")%></td>
			<td><%=objRS1("TxDate")%></td>
			<td><%=objRS1("KidneyType")%></td>
			<td><%=objRS1("EventDate")%></td>
			<td><%=labdate%></td>
			<td><%=testname%></td>
			<td><%=result%></td>
			
		</tr>
		
	<%MindRS.MoveNext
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