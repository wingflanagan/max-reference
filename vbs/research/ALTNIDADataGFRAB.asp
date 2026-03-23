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
					Dim minlabsdate
					Dim MRN
					Dim sql
					Dim mindRS
					Dim mindRS1
					Dim maxOrigin
					Dim mincollectdate
					Dim mincollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult
					Dim maxLabDate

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
							<center><font size=+1>Laboratory Results</font></center>
						<center><font size=+1>Mind Lab Data as of <%=Date%> </font></center>
						<br>
						<br>


<%

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from max_adm.viewHeartTransplants order by  Lastname", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>Lastname</th>
	<th>Firstname</th>
	<th>U#</th>
	<th>TxDate</th>
	<th>Lab</th>
	<th>LabDate</th>
	<th>LabResult</th>
	
	
<%Do while not objRS1.EOF


                    'Find the last Labs date 

										
                	maxlabdate=""
                	maxOrigin = ""
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

		
            sql = "SELECT maxDt=ifnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.collect_dttm < date('"&objRS1("FirstListed")&"') " & _
		" AND l.result <60 " & _
		" AND l.test_mcode IN ('GFRA','GFRB') "
		Set mindRS = conn_mind.Execute(sql)
		maxLabdate = mindRS("maxDt")
		
        MindRS.Close
		Set MindRS = Nothing
     
	If CDate(maxLabdate)<>"1/1/1900"  Then
	
	
	sql = "SELECT l.collect_dttm, result=ifnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '"&maxlabdate&"'" & _
		" AND l.test_mcode IN ('GFRA','GFRB') "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		MindRS.Close
		Set MindRS = Nothing
		
		%>
		<tr><td><%=objRS1("Lastname")%></td>
		    <td><%=objRS1("Firstname")%></td>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("FirstListed")%></td>
			<td>eGFR</td>
			<td><%=maxLabDate%></td>
			<td><%=labresult%></td>
			
			
		</tr>
<%End If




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