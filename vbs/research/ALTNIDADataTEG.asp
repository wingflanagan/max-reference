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
					Dim valK
					Dim valMA
					Dim valR
					Dim valANG
					Dim valMELDDate
					Dim valLY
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
				
				

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>MELD Data </font></center>
						<br>
						<br>


<table border=1 cellpadding="0" cellspacing="0" width="100%">
<tr><th bgcolor="#dbdbdb"><font size="-2">Patient Name</th>
    <th bgcolor="#dbdbdb"><font size="-2">TxDate</th>
     <th bgcolor="#dbdbdb"><font size="-2">LabDate</th>
    <th bgcolor="#dbdbdb"><font size="-2">R</th>
    <th bgcolor="#dbdbdb"><font size="-2">K</th>
    <th bgcolor="#dbdbdb"><font size="-2">ANGLE</th>
    <th bgcolor="#dbdbdb"><font size="-2">MA</th>
    <th bgcolor="#dbdbdb"><font size="-2">%LYS</th>
    
    
   
    
</tr>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select  * from max_adm.viewBambhaIRB10055 order by TxDate,Lastname "
objRS1.Open strOpen , Oconn, 1, 3
%>
<%Do while not objRS1.EOF
   
        LastSeenMD =""
    
    	'get lab Meld score   max_adm.viewBambhaIRB10055
						valK=""
                        valMA=""
                        valR=""
                        valANG=""
                        valLY=""
                        
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     set objRS = Server.CreateObject("ADODB.Recordset")   
                    maxlabsdate=""
                	maxOrigin = ""
                	maxlabdate=""
                   
					
		
		
		sql = "SELECT l.collect_dttm , result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode in ('TGNGL5') " & _
		" ORDER BY l.collect_dttm  "
		Set mindRS = conn_mind.Execute(sql)
		If mindRS.EOF then
		             %>
            <tr><td align="center"><font size="-2"><%=objRS1("LastName")%></td>
                <td align="center"><font size="-2"><%=objRS1("TxDate")%></td>
                <td align="center"><font size="-2"></td>
                <td align="center"><font size="-2"></td>
                <td align="center"><font size="-2"></td>
                <td align="center"><font size="-2"></td>
                <td align="center"><font size="-2"></td>
                <td align="center"><font size="-2"></td>
                
              
                
            </tr>
            <%
		End If
		Do While not mindRS.EOF
			 maxlabsdate=mindRS("collect_dttm")	
			 valANG = mindRS("result")
		     
                                          
                       
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		    " WHERE i1.id = '" & UMRN & "'" & _
		    " AND i1.ent_id = i2.ent_id" & _
		    " AND i2.id = l.pat_no" & _
		    " AND l.collect_dttm = '" &maxlabsdate& "'" & _
		    " AND l.test_mcode ='TGR5' "
		    Set mindRS1 = conn_mind.Execute(sql)
		    If not mindRS1.EOF then
		    valR = mindRS1("result")
		    else
		    valR =""
		    End If
    		
		    mindRS1.Close
		    Set mindRS1 = Nothing
        
           
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		    " WHERE i1.id = '" & UMRN & "'" & _
		    " AND i1.ent_id = i2.ent_id" & _
		    " AND i2.id = l.pat_no" & _
		    " AND l.collect_dttm = '" &maxlabsdate& "'" & _
		    " AND l.test_mcode ='TGMA5' "
		    Set mindRS1 = conn_mind.Execute(sql)
		    If not mindRS1.EOF then
		    valMA = mindRS1("result")
		    else
		    valMA = ""
		    End If
    		
		    mindRS1.Close
		    Set mindRS1 = Nothing
            
           
             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		    " WHERE i1.id = '" & UMRN & "'" & _
		    " AND i1.ent_id = i2.ent_id" & _
		    " AND i2.id = l.pat_no" & _
		    " AND l.collect_dttm = '" &maxlabsdate& "'" & _
		    " AND l.test_mcode ='LY30' "
		    Set mindRS1 = conn_mind.Execute(sql)
		    If not mindRS1.EOF then
		    valLY = mindRS1("result")
		    else
		    valLY = ""
		    End If
    		
		    mindRS1.Close
		    Set mindRS1 = Nothing
            
        
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		    " WHERE i1.id = '" & UMRN & "'" & _
		    " AND i1.ent_id = i2.ent_id" & _
		    " AND i2.id = l.pat_no" & _
		    " AND l.collect_dttm = '" &maxlabsdate& "'" & _
		    " AND l.test_mcode ='TGK5' "
		    Set mindRS1 = conn_mind.Execute(sql)
		    If not mindRS1.EOF then
		    valK = mindRS1("result")
		    else
		    valK =""
		    End If
		    mindRS1.Close
		    Set mindRS1 = Nothing
        
           
        
   
    %>
<tr><td align="center"><font size="-2"><%=objRS1("LastName")%></td>
    <td align="center"><font size="-2"><%=objRS1("TxDate")%></td>
    <td align="center"><font size="-2"><%=maxlabsdate%></td>
    <td align="center"><font size="-2"><%=valR%></td>
    <td align="center"><font size="-2"><%=valK%></td>
    <td align="center"><font size="-2"><%=valANG%></td>
    <td align="center"><font size="-2"><%=valMA%></td>
    <td align="center"><font size="-2"><%=valLY%></td>
    
  
    
</tr>
<%
mindRS.MoveNext
Loop
mindRS.Close
Set mindRS= Nothing

objRS1.MoveNext
Loop
objRS1.Close
Set objRS1 = Nothing%>


</table>
<%			
conn_mind.Close
					Set conn_mind = Nothing
					
oConn.Close
			Set oConn = Nothing%>
					</p>
	</body>

</html>
