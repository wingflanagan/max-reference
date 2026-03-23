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
				

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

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
objRS1.Open "Select * from max_adm.viewNgGlomeruloneph order by TxDate, Lastname ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>Lname</th>
	<th>TxDate</th>
	<th>U</th>
	<th>LabDate</th>
	<th>ALB</th>
	
	
<%Do while not objRS1.EOF%>

            <tr><td><%=objRS1("Lastname")%></td>
		    <td><%=objRS1("Txdate")%></td>
		   <td><%=objRS1("HospitalNum")%></td>
			
                  <%                  
                	MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
                	
                   	
	
                set objRS = Server.CreateObject("ADODB.Recordset")
                    objRS.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS1("PatientID")&"  and LabDate< dateadd(d,1280,'"&objRS1("Txdate")&"') and LabDate > dateadd(d,913,'"&objRS1("Txdate")&"') and  LabNum =7 order by LabDate desc " , oConn, 1, 3
            		
            		labdate=""
					labresult= ""
    
    
     sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		            " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		            " WHERE i1.id = '" & MRN & "'" & _
		            " AND i1.ent_id = i2.ent_id" & _
		            " AND i2.id = l.pat_no" & _
		            " AND l.collect_dttm < dateadd(d,1280,'"&objRS1("Txdate")&"') " & _
		            " AND l.collect_dttm > dateadd(d,913,'"&objRS1("Txdate")&"') " & _
		            " AND l.test_mcode ='CRE' "& _
		            " AND l.result IS NOT NULL "& _
		            " ORDER BY l.collect_dttm  desc"
						
					Set MindRS = conn_mind.Execute(sql) 
					
					
					
	             If not MindRS.EOF then
					    if not objRS.EOF then
					        If MindRS("collect_dttm")>objRS("LabDate") then
					        labdate=MindRS("collect_dttm")
					        labresult=MindRS("result")
					        Else
					        labdate=objRS("LabDate")
					        labresult=objRS("LabValue") 
					        End If
					    else
					    labdate=MindRS("collect_dttm")
					    labresult=MindRS("result")
					    End if
					Else
					   					
					    Set MindRS1 = conn_mindh.Execute(sql) 
					    
					    If not MindRS1.EOF then
					        if not objRS.EOF then
					            If MindRS1("collect_dttm")>objRS("LabDate") then
					            labdate=MindRS1("collect_dttm")
					            labresult=MindRS1("result")
					            Else
					            labdate=objRS("LabDate")
					            labresult=objRS("LabValue") 
					            End If
					        else
					        labdate=MindRS1("collect_dttm")
					        labresult=MindRS1("result")
					        End if
					       
					    Else
					
					        if not objRS.EOF then
					        labdate=objRS("LabDate")
					        labresult=objRS("LabValue") 
					        End If
					    End if    
					    
					      MindRS1.Close
                              Set MindRS1 = Nothing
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
					
					conn_mindh.Close
					Set conn_mindh = Nothing
					
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>