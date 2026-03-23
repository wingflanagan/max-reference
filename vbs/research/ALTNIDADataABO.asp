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
					Dim  MRN 
					Dim conn_mind
					Dim sql
					Dim MindRS
					Dim MindRS1
					Dim RHresult
					Dim Antiresult
					RHresult=""
					Dim result
					result=""
					Dim ABOdate
					ABOdate=""
					Dim conn_mindh

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")
					conn_tatyana.Execute("SET lockmode session where readlock = nolock")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")
					
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					conn_mindh.Execute("SET lockmode session where readlock = nolock")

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
'objRS1.Open "Select * from ForLabs ", oConn,1,3
'objRS1.Open "Select * from max_adm.qCultureDailyCheck ", oConn,1,3
objRS1.Open "Select * from ViewQueryMindLabs ", oConn,1,3
%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>PatientID</th>
	<th>U#</th>
	<th>Participant ID</th>
	<th>TxDate</th>
	<th>DateRequested</th>
	<th>Lab</th>
	<th>LabResult</th>
	<th>LabDate</th>
	<th>range</th>
	<th>Type</th>
	<th>flag</th>
	<th>note#</th>
<%Do while not objRS1.EOF


'Set objRS3 = Server.CreateObject("ADODB.Recordset")

'objRS3.open "SELECT pat_no, code=trim(test_mcode),sequence=sv_seq, abn_flag, result, collect_dttm, test_units, batt_mcode, batt_mcode_label, ref_range FROM vw_lab_batt_result_mcode WHERE test_mcode='LPASE'  and (pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"') order by pat_no asc,collect_dttm desc ",conn_tatyana ,1,3
'objRS3.open "SELECT lab_batt.specimen_type , note_no, lab_batt.collect_dttm, result=lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode), vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE  lab_result_txt.note_no=0 and vw_lab_result_mcode.mcode IN ('TOXA', 'TOXD','CDAG','CDTXB', 'CTAB') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' and lab_batt.collect_dttm > date('"&objRS1("Txdate")&"')+date('5 days') and lab_batt.collect_dttm < date('"&objRS1("Txdate")&"')+date('95 days') ",conn_tatyana,1,3
					
'objRS3.open "SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE   collect_dttm < date('"&objRS1("Txdate")&"')  and test_mcode IN ( 'RABOR') and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' ",conn_tatyana ,1,3
								
 MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
			        
			            sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=ifnull(r.result,-1),result_txt=trim(ifnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('RABOR','RRHR', 'RIATR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"
					
					
                	    Set MindRS = conn_mind.Execute(sql)
						'Loop through the recordset amalgaRS adding each record to the objRS1
					    Do While Not MindRS.EOF		  
					  
					     If MindRS("code") ="RABOR" Then
					        result = MindRS("result_txt")
					        ABOdate = MindRS("collect_dttm")
					     End If
					     If MindRS("code") ="RRHR" Then
					        RHresult = MindRS("result_txt")
					     End If
					     If MindRS("code") ="RIATR" Then
					        Antiresult = MindRS("result_txt")
					     End If
					   MindRS.MoveNext
					   Loop
					   
					    MindRS.Close
					    Set MindRS = Nothing
				   
					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)
					     
					     Do While Not MindRS1.EOF	
					     
					        If MindRS1("code") ="RABOR"  Then
					        result = MindRS1("result_txt")
					        ABOdate = MindRS1("collect_dttm")
					        End If
					        If MindRS1("code") ="RRHR" Then
					        RHresult = MindRS1("result_txt")
					        End If
					        If MindRS1("code") ="RIAT" Then
					        Antiresult = MindRS1("result_txt")
					        End If
					   
					     MindRS1.MoveNext
					   Loop
					     
					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If
			        
			Dim ABOMindResult
			Dim RhMindResult
			Dim AntiMindResult
			
			If InStr(Antiresult,"positive")>0 then 
			AntiMindResult="Positive"
			ElseIf InStr(RHresult,"negative")>0 then 
			AntiMindResult="Negative"
			End If
			
			
			If InStr(RHresult,"positive")>0 then 
			RhMindResult="POS"
			ElseIf InStr(RHresult,"negative")>0 then 
			RhMindResult="NEG"
			End If
			
			If InStr(result,"type A.")>0 then 
			ABOMindResult="A"
			ElseIf InStr(result,"type AB.")>0 then 
			ABOMindResult="AB"
			ElseIf InStr(result,"type B.")>0 then 
			ABOMindResult="B"
			ElseIf InStr(result,"type O.")>0 then 
			ABOMindResult="O" 
			Else  
			ABOMindResult=""
			End If        	

	%>
		<tr>	<td><%=objRS1("PatientID")%></td>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("Lastname")%></td>
			<td></td>
			<td></td>
			<td></td>
			<td><%=ABOMindResult%>
			   </td>
			<td><%=ABODate%></td>
			<td><%=RHresult%></td>
			<td><%=RhMindResult %></td>

			<td><%=AntiMindResult %></td>
			<td></td>
			
		</tr>
<%	

'objRS3.Close
'Set objRS3 = Nothing

objRS1.MoveNext
Loop%>
</table>


<%objRS1.Close
Set objRS1 = Nothing

                   

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing
					
					 conn_mind.Close
					Set conn_mind = Nothing
					
					conn_mindh.Close
					Set conn_mindh = Nothing
					%>
					</p>
	</body>

</html>