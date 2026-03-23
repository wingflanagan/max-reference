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
					Dim sql1
					Dim sql2
					Dim mindRS
					Dim mindRS1
					Dim mindRS2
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
 Set objRS = Server.CreateObject("ADODB.Recordset")
 objRS.Open "Select * from max_adm.viewAjitRenalBx200 " , oConn, 1, 3
				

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
	
	

	
<%Do while not objRS.EOF


                    'Find the last Labs date 

				
                    MRN = "U" & Replace(objRS("HospitalNum"),"-","")

				
		sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm > dateadd(d,0,'"&objRS("Txdate")&"') " & _
		" AND l.test_mcode ='CRE' "& _
        " ORDER BY l.collect_dttm "
            		
                		
					
             Set MindRS = conn_mind.Execute(sql)
            
	Do while not MindRS.EOF %>
		<tr>
			<td><%=objRS("Lastname")%></td>
			<td><%=objRS("Firstname")%></td>
			<td><%=objRS("HospitalNum")%></td>
			<td><%=objRS("Gender")%></td>
			<td><%=objRS("DOB")%></td>
			<td><%=objRS("TxDate")%></td>
			<td><%=objRS("KidneyType")%></td>
			<td><%=objRS("EventDate")%></td>
			<td><%=MindRS("collect_dttm")%></td>
			<td>CRE</td>
			<td><%If MindRS("result") > -1 Then response.write mindRS("result")%></td>
				
		</tr>
<%	
MindRS.MoveNext
Loop

 MindRS.Close
 Set MindRS = Nothing

 

objRS.MoveNext
Loop%>
</table>


<%objRS.Close
Set objRS = Nothing

					conn_mind.Close
					Set conn_mind = Nothing
				
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>