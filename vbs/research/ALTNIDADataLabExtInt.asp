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
					Dim labdate
					Dim labresult
					Dim ObjRS3
					Dim adText
					Dim Counter
					Dim conn_tatyana
					Dim maxlabsbili
					Dim MRN
					Dim sql
					Dim sql1
					Dim mindRS
					Dim mindRS1
					Dim minOrigin
					Dim maxcollectbili
					Dim maxcollectbili1
					Dim conn_mind,conn_mindh
					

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
objRS1.Open "Select * from max_adm.viewLecaAllosureLabs ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>Name</th>
	<th>U</th>
	<th>TxDate</th>
	<th>AlloDate</th>
	<th>LabDate</th>
	<th>CRE</th>
	
	
<%Do while not objRS1.EOF%>

            <tr><td><%=objRS1("Name")%></td>
		    <td><%=objRS1("MRN")%></td>
		   <td><%=objRS1("Txdate")%></td>
		    <td><%=objRS1("Allodate")%></td>
			
                  <%                  
                	MRN = "U" & Replace(objRS1("MRN"),"-","")
                	
                   	
	
                set objRS = Server.CreateObject("ADODB.Recordset")
                    objRS.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS1("PatientID")&"  and LabDate< dateadd(d,30,'"&objRS1("Allodate")&"')  and  LabNum =117 order by LabDate desc " , oConn, 1, 3
                    'objRS.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS1("PatientID")&"  and  LabNum =48 order by LabDate desc " , oConn, 1, 3
            		
            		labdate=""
					labresult= ""
    
    sql = "SELECT DISTINCT code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.lab_result_txt not like '%cancel%'" & _
            		" AND t.lab_result_txt not like '%Patient%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.collect_dttm < dateadd(d,30,'"&objRS1("Allodate")&"') " & _  
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('TPPU') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		
     sql1 = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		            " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		            " WHERE i1.id = '" & MRN & "'" & _
		            " AND i1.ent_id = i2.ent_id" & _
		            " AND i2.id = l.pat_no" & _
		         
		            " AND l.test_mcode ='PCRAT' "& _
		            " AND l.result IS NOT NULL "& _
		            " ORDER BY l.collect_dttm  desc"
						
					Set MindRS = conn_mind.Execute(sql) 
	             If not MindRS.EOF then
					    if not objRS.EOF then
					        If MindRS("collect_dttm")>objRS("LabDate") then
					        labdate=MindRS("collect_dttm")
					            If MindRS("result") > -1 Then
					            labresult=MindRS("result")
					            else
					            labresult = MindRS("result_txt")
					            end if
					        Else
					        labdate=objRS("LabDate")
					        labresult=objRS("LabValue") 
					        End If
					    else
					    labdate=MindRS("collect_dttm")
					        If MindRS("result") > -1 Then
					            labresult=MindRS("result")
					            else
					            labresult = MindRS("result_txt")
					            end if
					    End if
					Else
					    if not objRS.EOF then
					    labdate=objRS("LabDate")
					    labresult=objRS("LabValue") 
					    End If
					End If    

	%>
		
			<td><%=labdate%></td>
			<td><%=labresult%></td>
	
	
	<%
	objRS.Close
    Set objRS = Nothing
	MindRS.Close
    Set MindRS = Nothing
    
   %>
    
  		</tr>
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