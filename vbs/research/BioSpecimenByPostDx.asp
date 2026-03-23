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
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim objRS3
					Dim strSQL3
					Dim strOpen
					Dim MindRS1
					Dim MRN
					Dim sql
					Dim sql1
					Dim objParm
					Dim result
					Dim labDate
					Dim ObjRS
					Dim adText
					Dim MindRS
					Dim Counter
					Dim i
					DIm txtOrgan
					Dim txtDx
					Dim PersonCounter
					Dim conn_mind
					Dim conn_mindh

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
				

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
				
					
				
				If Len(Request.Form("txtDx"))>0 then txtDx=Request.Form("txtDx") else txtDx=Request.QueryString("DX")
					

                If Request.Form("txtOrgan")= "Liver" or Request.QueryString("ORG")="Liver" then
                
                    txtOrgan="Liver"

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listBioSpecimenL "
                         
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by PtIDNumber "
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3
                    
                ElseIf Request.Form("txtOrgan")= "Kidney" or Request.QueryString("ORG")="Kidney" then
                
                    txtOrgan="Kidney"

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listBioSpecimenK "
                         
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by PtIDNumber "
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3   
                    
                 Elseif Request.Form("txtOrgan")= "Heart" or Request.QueryString("ORG")="Heart" then
                 
                    txtOrgan="Heart"

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listBioSpecimenH  "
                    
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by PtIDNumber "
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3
                    
                Elseif Request.Form("txtOrgan")= "Lung" or Request.QueryString("ORG")="Lung" then
                 
                    txtOrgan="Lung"

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listBioSpecimenLU  "
                    
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by PtIDNumber "
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3   
                    
                    
                    
                End If %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1><%=txtOrgan %> Transplant Bio Specimen</font></center>
						<center><font size=+1>All Specimen And Post-Tx Diagnosis of <%=txtDx %> as of <%=Date%> </font></center>
						<br>
						<br>
<%if txtDx="CMV-PCR" then %>
            <table border=1 cellpadding="0" cellspacing="0" width="100%">
            <th>#</th>
            <th>TestDate</th>
            <th>TestResult</th>
            <%

            PersonCounter = 0
            For i = 0 to objRS1.Fields.Count -1%>
            <th><a href="../research/BioSpecimenByPostDx.asp?DX=<%=txtDx%>&ORG=<%=txtOrgan%>&ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

            <%next%>

            <%Do while not objRS1.EOF

            result=""
            labDate=""

            MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
                    			        
		                                sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
        		                    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
        		                    " LEFT JOIN lab_result_txt t" & _
        		                    " ON r.pat_no = t.pat_no" & _
        		                    " AND r.lab_result_seq = t.lab_result_seq" & _
        		                    " AND t.lab_result_txt_order = 0" & _
        		                    " AND t.note_no = 0" & _
        		                    " AND t.lab_result_txt not like '%None detected%'" & _
        		                    " AND t.lab_result_txt not like '%Wrong test%'" & _
        		                    " AND t.lab_result_txt not like '%Test added%'" & _
        		                    " AND t.lab_result_txt not like '%Cancel%'" & _
        		                    " AND t.lab_result_txt not like '%Duplicate%'" & _
        		                    " AND t.lab_result_txt not like '%Reorder requested%'" & _
        		                    " AND t.lab_result_txt not like '%Please see%'" & _
        		                    " AND t.lab_result_txt not like '%Not Calculated%'" & _
        		                    " AND t.lab_result_txt not like '%Data entry correction%'," & _
        		                    " mcode m" & _
        		                    " WHERE i1.id = '" & MRN & "'" & _
        		                    " AND i1.ent_id = i2.ent_id" & _
        		                    " AND i2.id = b.pat_no " & _
        		                    " AND b.collect_dttm > '"&objRS1("TxDate")&"'" & _
        		                    " AND b.pat_no = r.pat_no" & _
        		                    " AND b.lab_batt_seq = r.lab_batt_seq" & _
        		                    " AND m.mcode IN ('CMQNR','CMLOG','CMVQN','CMVQNR')"& _
        		                    " AND r.test_mcode_seq = m.mcode_seq ORDER BY b.collect_dttm  "
                					
                					 Set MindRS = conn_mind.Execute(sql)
					 Do while not  MindRS.EOF 			  
                					  
				                                 If MindRS("result") > -1 Then
				                                 result = Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")
				                                 labDate=MindRS("collect_dttm")
				                                 ElseIf Len(MindRS("result_txt")) > 0 Then
				                                    result = MindRS("result_txt")
				                                    labDate=MindRS("collect_dttm")
				                                 If IsNumeric(result) Then
				                                     result = Round(result,2)&" "&MindRS("test_units")
				                                     labDate=MindRS("collect_dttm")
				                                 End If
				                                 End If
				                        
                					   
				                        
                				                        

                     If Len(result)>0 then


                            Response.write "<tr>"%>
                            <td>
                            <%PersonCounter = PersonCounter+1
                            response.write PersonCounter%>
                            </td>

                            <td><%=LabDate %></td>
                            <td><%=result %></td>

                            <%For i = 0 to objRS1.Fields.Count -1
                            Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
                            next
                            Response.write "</tr>"

                     End If 
                     
                     
                     result=""
                     labDate=""
                     MindRS.MoveNext
                     Loop
                     
                     MindRS.Close
				     Set MindRS = Nothing

            objRS1.MoveNext
            Loop%>
            </table>
            
 <%end if %>  
 
 <%if txtDx="EBV-PCR" then %>
            <table border=1 cellpadding="0" cellspacing="0" width="100%">
            <th>#</th>
            <th>TestDate</th>
            <th>TestResult</th>
            <%

            PersonCounter = 0
            For i = 0 to objRS1.Fields.Count -1%>
            <th><a href="../research/BioSpecimenByPostDx.asp?DX=<%=txtDx%>&ORG=<%=txtOrgan%>&ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

            <%next%>

            <%Do while not objRS1.EOF

            result=""
            labDate=""

            MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
                    			        
		                                sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
        		                    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
        		                    " LEFT JOIN lab_result_txt t" & _
        		                    " ON r.pat_no = t.pat_no" & _
        		                    " AND r.lab_result_seq = t.lab_result_seq" & _
        		                    " AND t.lab_result_txt_order = 0" & _
        		                    " AND t.note_no = 0" & _
        		                    " AND t.lab_result_txt not like '%None detected%'" & _
        		                    " AND t.lab_result_txt not like '%Wrong test%'" & _
        		                    " AND t.lab_result_txt not like '%Canceled%'" & _
        		                    " AND t.lab_result_txt not like '%Cancelled%'" & _
        		                    " AND t.lab_result_txt not like '%Data entry correction%'," & _
        		                    " mcode m" & _
        		                    " WHERE i1.id = '" & MRN & "'" & _
        		                    " AND i1.ent_id = i2.ent_id" & _
        		                    " AND i2.id = b.pat_no " & _
        		                    " AND b.collect_dttm > '"&objRS1("TxDate")&"'" & _
        		                    " AND b.pat_no = r.pat_no" & _
        		                    " AND b.lab_batt_seq = r.lab_batt_seq" & _
        		                    " AND m.mcode IN ('EBVQNR','EBQNR')"& _
        		                    " AND r.test_mcode_seq = m.mcode_seq ORDER BY b.collect_dttm  "
                					
                					 Set MindRS = conn_mind.Execute(sql)
					 Do while not  MindRS.EOF 			  
                					  
				                                 If MindRS("result") > -1 Then
				                                 result = Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")
				                                 labDate=MindRS("collect_dttm")
				                                 ElseIf Len(MindRS("result_txt")) > 0 Then
				                                    result = MindRS("result_txt")
				                                    labDate=MindRS("collect_dttm")
				                                 If IsNumeric(result) Then
				                                     result = Round(result,2)&" "&MindRS("test_units")
				                                     labDate=MindRS("collect_dttm")
				                                 End If
				                                 End If
				                        
                					   
				                        
                				                        

                     If Len(result)>0 then


                            Response.write "<tr>"%>
                            <td>
                            <%PersonCounter = PersonCounter+1
                            response.write PersonCounter%>
                            </td>

                            <td><%=LabDate %></td>
                            <td><%=result %></td>

                            <%For i = 0 to objRS1.Fields.Count -1
                            Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
                            next
                            Response.write "</tr>"

                     End If 
                     
                     
                     result=""
                     labDate=""
                     MindRS.MoveNext
                     Loop
                     
                     MindRS.Close
				     Set MindRS = Nothing

            objRS1.MoveNext
            Loop%>
            </table>
            
 <%end if %>  
 
 <%if txtDx="TB-Ag" then %>
            <table border=1 cellpadding="0" cellspacing="0" width="100%">
            <th>#</th>
            <th>TestDate</th>
            <th>TestResult</th>
            <%

            PersonCounter = 0
            For i = 0 to objRS1.Fields.Count -1%>
            <th><a href="../research/BioSpecimenByPostDx.asp?DX=<%=txtDx%>&ORG=<%=txtOrgan%>&ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

            <%next%>

            <%Do while not objRS1.EOF

            result=""
            labDate=""

            MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
                    			        
		                            sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
        		                    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
        		                    " LEFT JOIN lab_result_txt t" & _
        		                    " ON r.pat_no = t.pat_no" & _
        		                    " AND r.lab_result_seq = t.lab_result_seq" & _
        		                    " AND t.lab_result_txt_order = 0" & _
        		                    " AND t.note_no = 0" & _
        		                    " AND t.lab_result_txt not like '%Indeterminate quantiferon%'" & _
        		                    " AND t.lab_result_txt not like '%NOT likely%'" & _
        		                    " AND t.lab_result_txt not like '%Reorder%'" & _
        		                    " AND t.lab_result_txt not like '%Wrong test%'" & _
        		                    " AND t.lab_result_txt not like '%Canceled%'" & _
        		                    " AND t.lab_result_txt not like '%Cancelled%'" & _
        		                    " AND t.lab_result_txt not like '%Data entry correction%'," & _
        		                    " mcode m" & _
        		                    " WHERE i1.id = '" & MRN & "'" & _
        		                    " AND i1.ent_id = i2.ent_id" & _
        		                    " AND i2.id = b.pat_no " & _
        		                    " AND b.collect_dttm > '"&objRS1("TxDate")&"'" & _
        		                    " AND b.pat_no = r.pat_no" & _
        		                    " AND b.lab_batt_seq = r.lab_batt_seq" & _
        		                    " AND m.mcode IN ('QFINT')"& _
        		                    " AND r.test_mcode_seq = m.mcode_seq ORDER BY b.collect_dttm  "
                					
                					
            	                       Set MindRS = conn_mind.Execute(sql)
					 Do while not  MindRS.EOF 			  
                					  
				                                 If MindRS("result") > -1 Then
				                                 result = Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")
				                                 labDate=MindRS("collect_dttm")
				                                 ElseIf Len(MindRS("result_txt")) > 0 Then
				                                    result = MindRS("result_txt")
				                                    labDate=MindRS("collect_dttm")
				                                 If IsNumeric(result) Then
				                                     result = Round(result,2)&" "&MindRS("test_units")
				                                     labDate=MindRS("collect_dttm")
				                                 End If
				                                 End If
				                        
                					   
				                        
                				                        

                     If Len(result)>0 then


                            Response.write "<tr>"%>
                            <td>
                            <%PersonCounter = PersonCounter+1
                            response.write PersonCounter%>
                            </td>

                            <td><%=LabDate %></td>
                            <td><%=result %></td>

                            <%For i = 0 to objRS1.Fields.Count -1
                            Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
                            next
                            Response.write "</tr>"

                     End If 
                     
                     
                     result=""
                     labDate=""
                     MindRS.MoveNext
                     Loop
                     
                     MindRS.Close
				     Set MindRS = Nothing

            objRS1.MoveNext
            Loop%>
            </table>
            
 <%end if %>          
 
 
 <%if txtDx="RVI-PCR" then %>
            <table border=1 cellpadding="0" cellspacing="0" width="100%">
            <th>#</th>
            <th>TestDate</th>
            <th>TestResult</th>
            <%

            PersonCounter = 0
            For i = 0 to objRS1.Fields.Count -1%>
            <th><a href="../research/BioSpecimenByPostDx.asp?DX=<%=txtDx%>&ORG=<%=txtOrgan%>&ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

            <%next%>

            <%Do while not objRS1.EOF

            result=""
            labDate=""

            MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
                    			        
		                            sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, LabLabel=m.mcode_label,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
        		                    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
        		                    " LEFT JOIN lab_result_txt t" & _
        		                    " ON r.pat_no = t.pat_no" & _
        		                    " AND r.lab_result_seq = t.lab_result_seq" & _
        		                    " AND t.lab_result_txt_order = 0" & _
        		                    " AND t.note_no = 0" & _
        		                    " AND t.lab_result_txt like '%Positive%'" & _
        		                    " AND t.lab_result_txt not like '%Negative%'" & _
        		                    " AND t.lab_result_txt not like '%Duplicate%'" & _
        		                    " AND t.lab_result_txt not like '%None detected%'" & _
        		                    " AND t.lab_result_txt not like '%Wrong test%'" & _
        		                    " AND t.lab_result_txt not like '%Cancel%'" & _
        		                    " AND t.lab_result_txt not like '%Data entry correction%'," & _
        		                    " mcode m" & _
        		                    " WHERE i1.id = '" & MRN & "'" & _
        		                    " AND i1.ent_id = i2.ent_id" & _
        		                    " AND i2.id = b.pat_no " & _
        		                    " AND b.collect_dttm > '"&objRS1("TxDate")&"'" & _
        		                    " AND b.pat_no = r.pat_no" & _
        		                    " AND b.lab_batt_seq = r.lab_batt_seq" & _
        		                    " AND m.mcode IN ('RSQSD','REFQNT','REVMPV','REVP1','REVP2','REVP3','REVP4','REVRSV','REVFLA','REVFLB','REVCV','REVRHN','REVADV','REVBOC','RSQINT','REVSQT','FABRMC','VCS','FLURSV','VCSIHS','RVFQNT','FLUMC')"& _
        		                    " AND r.test_mcode_seq = m.mcode_seq ORDER BY b.collect_dttm  "
                					
                					
            	                        Set MindRS = conn_mind.Execute(sql)
					 Do while not  MindRS.EOF 			  
                					  
				                                 If Len(MindRS("result_txt")) > 0 Then
				                                    result = MindRS("LabLabel")&": "&MindRS("result_txt")
				                                    labDate=MindRS("collect_dttm")
				                                 
				                                    sql1 = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, LabLabel=m.mcode_label,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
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
        		                                    " AND b.collect_dttm = '"&MindRS("collect_dttm")&"'" & _
        		                                    " AND b.pat_no = r.pat_no" & _
        		                                    " AND b.lab_batt_seq = r.lab_batt_seq" & _
        		                                    " AND m.mcode IN ('RSQSD')"& _
        		                                    " AND r.test_mcode_seq = m.mcode_seq ORDER BY b.collect_dttm  "
                                					                               					
            	                                        Set MindRS1 = conn_mind.Execute(sql1)
            	                                    If not MindRS1.EOF then    
                				                    If Len(MindRS1("result_txt")) > 0 Then      
                				                        result = MindRS1("result_txt")&": "&result
                				                    End If  
                				                    End If
                				                    MindRS1.Close
				                                     Set MindRS1 = Nothing  
				                                 
				                                 End If
				                        
                					   
				                        
                				                        

                     If Len(result)>0 then


                            Response.write "<tr>"%>
                            <td>
                            <%PersonCounter = PersonCounter+1
                            response.write PersonCounter%>
                            </td>

                            <td><%=LabDate %></td>
                            <td><%=result %></td>

                            <%For i = 0 to objRS1.Fields.Count -1
                            Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
                            next
                            Response.write "</tr>"

                     End If 
                     
                     
                     result=""
                     labDate=""
                     MindRS.MoveNext
                     Loop
                     
                     MindRS.Close
				     Set MindRS = Nothing

            objRS1.MoveNext
            Loop%>
            </table>
            
 <%end if %>        
 
 <%if txtDx="Fungal" then %>
            <table border=1 cellpadding="0" cellspacing="0" width="100%">
            <th>#</th>
            <th>TestDate</th>
            <th>TestResult</th>
            <%

            PersonCounter = 0
            For i = 0 to objRS1.Fields.Count -1%>
            <th><a href="../research/BioSpecimenByPostDx.asp?DX=<%=txtDx%>&ORG=<%=txtOrgan%>&ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

            <%next%>

            <%Do while not objRS1.EOF

            result=""
            labDate=""

            MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
                    			        
		                            sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, LabLabel=m.mcode_label, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
        		                    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
        		                    " LEFT JOIN lab_result_txt t" & _
        		                    " ON r.pat_no = t.pat_no" & _
        		                    " AND r.lab_result_seq = t.lab_result_seq" & _
        		                    " AND t.lab_result_txt_order = 0" & _
        		                    " AND t.note_no = 0" & _
        		                    " AND t.lab_result_txt not like '%No %'" & _
        		                    " AND t.lab_result_txt not like '%Negative%'" & _
        		                    " AND t.lab_result_txt not like '%Reorder %'" & _
        		                    " AND t.lab_result_txt not like '%Incorrect %'" & _
        		                    " AND t.lab_result_txt not like '%Amended %'" & _
        		                    " AND t.lab_result_txt not like '%Notified%'" & _
        		                    " AND t.lab_result_txt not like '%See link%'" & _
        		                    " AND t.lab_result_txt not like '%Standard sensitivity %'" & _
        		                    " AND t.lab_result_txt not like '%Previously issued%'" & _
        		                    " AND t.lab_result_txt not like '%Called %'" & _
        		                    " AND t.lab_result_txt not like '%See %'" & _
        		                    " AND t.lab_result_txt not like '%Wrong test%'" & _
        		                    " AND t.lab_result_txt not like '%Not done%'" & _
        		                    " AND t.lab_result_txt not like '%Duplicate request%'" & _
        		                    " AND t.lab_result_txt not like '%Cancel%'" & _
        		                    " AND t.lab_result_txt not like '%Telephoned with%'" & _
        		                    " AND t.lab_result_txt not like '%Data entry correction%'," & _
        		                    " mcode m" & _
        		                    " WHERE i1.id = '" & MRN & "'" & _
        		                    " AND i1.ent_id = i2.ent_id" & _
        		                    " AND i2.id = b.pat_no " & _
        		                    " AND b.collect_dttm > '"&objRS1("TxDate")&"'" & _
        		                    " AND b.pat_no = r.pat_no" & _
        		                    " AND b.lab_batt_seq = r.lab_batt_seq" & _
        		                    " AND m.mcode IN ('CULT','ZGMPCR','SRCAFS','BALASR','ASPGMR','ASPPCR')"& _
        		                    " AND r.test_mcode_seq = m.mcode_seq ORDER BY b.collect_dttm  "
                					
                					
            	                      Set MindRS = conn_mind.Execute(sql)
					 Do while not  MindRS.EOF 			  
                					  
				                                 If MindRS("result") > -1 Then
				                                 result = Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")
				                                 labDate=MindRS("collect_dttm")
				                                 ElseIf Len(MindRS("result_txt")) > 0 Then
				                                    result = MindRS("LabLabel")&": "&MindRS("result_txt")
				                                    labDate=MindRS("collect_dttm")
				                                 If IsNumeric(result) Then
				                                     result = Round(result,2)&" "&MindRS("test_units")
				                                     labDate=MindRS("collect_dttm")
				                                 End If
				                                 End If
				                        
                					   
				                        
                				                        

                     If Len(result)>0 then


                            Response.write "<tr>"%>
                            <td>
                            <%PersonCounter = PersonCounter+1
                            response.write PersonCounter%>
                            </td>

                            <td><%=LabDate %></td>
                            <td><%=result %></td>

                            <%For i = 0 to objRS1.Fields.Count -1
                            Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
                            next
                            Response.write "</tr>"

                     End If 
                     
                     
                     result=""
                     labDate=""
                     MindRS.MoveNext
                     Loop
                     
                     MindRS.Close
				     Set MindRS = Nothing

            objRS1.MoveNext
            Loop%>
            </table>
            
 <%end if %>          


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>