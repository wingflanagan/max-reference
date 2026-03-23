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
					Dim labdate
					Dim result
					Dim mindRS
					Dim mindRS1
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
objRS1.Open "Select * from max_adm.viewFisherUPN order by   Lastname, TxDate ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>TxDate</th>
	<th>LastName</th>
	<th>FirstName</th>
	<th>UNum</th>
	<th>CultDate</th>
	<th>Site</th>
	<th>Result</th>
	
	
	
<%Do while not objRS1.EOF
					            
		            sql = "SELECT DISTINCT t.*,b.upd_dttm, code=trim(m.mcode),b.specimen_type,m.mcode_label,result_status=trim(isnull(b.result_status,'')),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt like '%%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & objRS1("MRN") & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm > '11/23/2012' " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CULT','EXAM') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm desc"
		            
											
						
					Set MindRS = conn_mind.Execute(sql)
					
		    
							
Do while not  MindRS.EOF 

                        result=""
                	    labdate=""		  
                	 			     
					
					     If Len(MindRS("result_txt"))>0  Then
					        result = MindRS("result_txt")
					        labdate = MindRS("collect_dttm") 
					     				       
					     
                                %><tr><td><%=objRS1("TxDate")%></td>
			                                <td><%=objRS1("Lastname")%></td>
			                                <td><%=objRS1("Firstname")%></td>
			                                <td><%=objRS1("MRN")%></td>
		                                    <td><%=labdate%></td>
			                                <td><%="0:"&MindRS(0)&", 1:"&MindRS(1)&", 2:"&MindRS(2)&", 3:"&MindRS(3)&", 4:"&MindRS(4)&", 5:"&MindRS(5)&", 6:"&MindRS(6)&", 7:"&MindRS(7)&", 8:"&MindRS(8)&", 9:"&MindRS(9)&", 10:"&MindRS(10)&", 11:"&MindRS(11)&", 12:"&MindRS(12)&", 13:"&MindRS(13)&", 14:"&MindRS(14)&", 15:"&MindRS(15)&", 16:"&MindRS(16)&", 17:"&MindRS(17)&", 18:"&MindRS(18)&", 19:"&MindRS(19)&", 20:"&MindRS(20)&" "&MindRS("upd_dttm")&" "&MindRS("mcode_label")&" "&MindRS("specimen_type")&" "&MindRS("result_txt")%></td>
			                               <td><%=result%></td>
			                                </tr>
                                <%
                          End If

MindRS.MoveNext
Loop
 
 MindRS.Close
 Set MindRS = Nothing      			
%>	
    
   
		
<%	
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