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
					Dim conn_tatyana
					Dim adCmdStoredProc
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
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim MindRS1
					Dim MindRS
					Dim adVarChar
					Dim conn_mind
					Dim conn_mindh
					Dim MRN
					DIm sql
					Dim adInteger
					Dim minddate
					Dim adDate
	            	Dim maxdate
	            	maxdate=""
	            	Dim requestedMonths 
	            	Dim LookUpDate
	            	Dim maxcollectdate
	            	Dim maxcollectdate1
	            	Dim collectCRE
	            	Dim collect1CRE
	            	Dim maxCRE
	            	Dim labvaluemax
	            	Dim labdatemax

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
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
						<center><font size=+1>Post KP Transplant Recipients Between 3 months and 3 years Out and Last Labs CR>2 as of <%=Date%> </font></center>
						<br>
						<br>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>NC</th>
<th>Patient Name</th>
<th>U#</th>
<th>EPTS</th>
<th>Status</th>
<th>Tx Date</th>
<th>KDPI</th>
<th>Last Labs</th>
<th>Last CRE</th>
<th>Days from Last Labs</th>				

<%
		Set objRS = Server.CreateObject("ADODB.recordset")
		objRS.Open "Select* from max_adm.listKPTxLess3Years order by EmployFName, TxDate ", oConn, 1, 3
		
	
	
Do While Not objRS.EOF	
	       
		 MRN = "U" & Replace(objRS("HospitalNum"),"-","")
		 
		sql = "SELECT maxcollectdate=l.collect_dttm, result = l.result " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='CRE' "& _
        " ORDER BY l.collect_dttm  desc"
	
	    
		 		 
		
		Set mindRS = conn_mind.Execute(sql)
		if not MindRS.EOF then
		maxcollectdate =  MindRS("maxcollectdate")
		collectCRE = MindRS("result")
		Else
		maxcollectdate = "1/1/1900"
		collectCRE = "0"
		End IF
		
		Set mindRS1 = conn_mindh.Execute(sql)
		if not MindRS1.EOF then
		maxcollectdate1 =  MindRS1("maxcollectdate")
		collect1CRE = MindRS1("result")
		Else
		maxcollectdate1 = "1/1/1900"
		collect1CRE = "0"
		End If
				
		
		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select LabDate  , LabValue From LabValues Where (LabNum = 7)   and PatientID="&objRS("PatientID")&" order by labdate desc " , oConn, 1, 3
		If not objRS4.EOF then 
		labdatemax = objRS4("labdate")
		labvaluemax = objRS4("labvalue")
		Else
		labdatemax = "1/1/1900"
		labvaluemax = "0"
		End If
		
		If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(labdatemax) Then
		  maxdate = maxcollectdate
		  maxCRE = collectCRE
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(labdatemax) Then
		 maxdate = maxcollectdate1
		 maxCRE = collect1CRE
		Else
		  maxdate = labdatemax
		  maxCRE = labvaluemax
		End If
		
		
	
		objRS4.close
		Set objRS4 = Nothing
		
		MindRS.close
		Set MindRS = Nothing
		MindRS1.close
		Set MindRS1 = Nothing
	
	    	
 If maxCRE > "2" then%>	

 
 <TR> 
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=objRS("EmployFName")%></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=objRS("LastName")&", "&objRS("FirstName")%></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=objRS("HospitalNum") %></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=objRS("EPTSScore") %></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=objRS("PatientStatus") %></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=objRS("TxDate") %></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=objRS("KDPI") %></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=maxdate%></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%> <%=Round(maxCRE,2)%></td>
 <td><%if maxCRE>"2" then response.write "<font color=red>"%><%=DATEDIFF("d", maxdate, NOW()) %></td>
 </TR> 

  
 

<%End IF
objRS.MoveNext
	Loop
	%>
</table>
<%'Close and dereference database objects
objRS.Close
Set objRS = Nothing
                    conn_mind.Close
					Set conn_mind = Nothing
                    conn_mindh.Close
					Set conn_mindh = Nothing
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
