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
					Dim objRS3
					Dim objRS6
					Dim mindRSBil1
					Dim objCmd
					Dim LastSeenMD
					Dim objParm2
					Dim ObjRS2
					Dim ObjRS2bis
					Dim ObjRS3bis
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim ObjRS4
					Dim ObjRS5
					Dim Labresult
					Dim MindRSApp
					Dim mindRSBil
					Dim conn_mind
					Dim conn_mindh
					Dim valCre
					Dim valBili
					Dim valNa
					Dim valINR
					Dim valMELDDate
					Dim valMELD
					Dim objRSBil
					Dim UMRN
					Dim mindRS
					Dim mindRS1
					Dim maxlabdate
					Dim maxOrigin
					Dim maxlabsdate
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
				
					
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
				

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>MELD Data </font></center>
						<br>
						<br>


<table border=1 cellpadding="0" cellspacing="0" width="100%">
<tr><th>MRN</th>
	
	<th>TestDate</th>
	
    <th>MELD</th>
    <th>LabDate</th>
</tr>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select  * from max_adm.viewPerkinsLiverPleuralEffusion "
objRS1.Open strOpen , Oconn, 1, 3
%>
<%Do while not objRS1.EOF
   
        LastSeenMD =""
    
    	'get lab Meld score
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""
                    
                        valMELDDate=""
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     
                    maxlabsdate=""
                	maxOrigin = ""
                	maxlabdate=""
                   
					
		
		
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.collect_dttm < dateadd(d,0,'"&objRS1("TxDate")&"') " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = "1/1/1900"
		Do While not mindRS.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil = conn_mind.Execute(sql)
		        if not mindRSBil.EOF then
					    maxcollectdate=mindRS("collect_dttm")
					    mindRSBil.Close
		                Set mindRSBil = Nothing
		                Exit Do
					else
					    mindRS.MoveNext  
					    mindRSBil.Close
		                Set mindRSBil = Nothing
					    
					End If    
		Loop
		
		
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.collect_dttm < dateadd(d,0,'"&objRS1("TxDate")&"') " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = "1/1/1900"
		Do While not mindRS1.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS1("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil1 = conn_mindh.Execute(sql)
		        if not mindRSBil1.EOF then
					    maxcollectdate1=mindRS1("collect_dttm")
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
		                Exit Do
					else
					    mindRS1.MoveNext  
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
					    
					End If    
		Loop
	
					
If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

		If CDate(maxcollectdate) > CDate(maxcollectdate1)  Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		
		End If

End If
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing
					
			labresult = ""		

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing
        
        	    
        
        End If

End If          

                    If Len(labresult)>0 then
                         If labresult<1 then 
                            valINR = 1
                         Else 
                            valINR= labresult 
                         End If
                        End If   
                        
                        
			labresult = ""	
			
If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        	    
        
        End If

End If

                        
                        
                  If Len(labresult)>0  then
                     If labresult<125 then 
                        valNa = 125
                     Elseif labresult>137 then 
                        valNa = 137
                     Else 
                        valNa= labresult 
                     End If
                    End If  
    
                    
                    
  labresult = ""					

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
            
        
        End If

End If

                If Len(labresult)>0  then
                     If labresult<1 then 
                        valBili = 1
                     Else 
                        valBili= labresult 
                     End If
                    End If
                        
                        
                    
    
                    
                    
  labresult = ""		
  

                        

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing
        
        	    
        
        End If

End If                   
                    
                    
                    If Len(labresult)>0 then
                    If  labresult<1 then 
                        valCre = 1
                     Elseif labresult>4 then 
                        valCre = 4
                     Else
                        valCre= labresult 
                     End If
                    End If

                    

                        

                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)
                        
                         If valMELD>40 then 
					             valMELD = 40
					        End If
					        
					        If valMELD>11 and Len(valNa)>0 then
					        valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
        					
        					End If
                        
                        End If
                        
                        

   
    %>
<tr>        <td><%=UMRN%></td>
			
			<td><%=objRS1("TxDate")%></td>
    <td align="center"><font size="-2"><%=valCre%></td>
     <td align="center"><font size="-2"><%=valINR%></td>
      <td align="center"><font size="-2"><%=valBili%></td>
       <td align="center"><font size="-2"><%=valNa%></td>
    <td align="center"><font size="-2"><%=valMELD%></td>
    <td align="center"><font size="-2"><%=maxlabsdate %></td>
    
    
</tr>
<%



objRS1.MoveNext
Loop
objRS1.Close
Set objRS1 = Nothing%>


</table>
<%			
conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing
oConn.Close
			Set oConn = Nothing%>
					</p>
	</body>

</html>
