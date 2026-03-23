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
	<th>PatientName</th>
	<th>U#</th>
	<th>TxDate</th>
	<th>LabDate</th>
	<th>LabResult</th>
	<th>Type</th>
	
<%Do while not objRS1.EOF


                    'Find the last Labs date 

					set objRS = Server.CreateObject("ADODB.Recordset")
					
                	maxlabsdate=""
                	maxOrigin = ""
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")


					objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =85 and LabDate>=DateAdd(day,913,'"&objRS1("Txdate")&"') and LabDate <= DateAdd(day,1280,'"&objRS1("Txdate")&"')  " , oConn, 1, 3
					
		sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.collect_dttm <= dateadd(d,1280,'"&objRS1("Txdate")&"') " & _
		" AND l.collect_dttm >= dateadd(d,913,'"&objRS1("Txdate")&"') " & _
		" AND l.test_mcode in ('UTPQL') "
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = mindRS("maxDt")
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = mindRS1("maxDt")
							


					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = objRS("maxlabdate")
		  maxOrigin = "Ext"
		End If


					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing
					
			labresult = ""		

If CDate(maxlabsdate)="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
        
        sql = "SELECT DISTINCT code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm = '" &maxlabsdate& "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('UTPQL') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"
        
          
		Set mindRS = conn_mind.Execute(sql)
		If MindRS("result") > -1 Then
		    labresult = mindRS("result")
		else
		    labresult = MindRS("result_txt")
		end if			            
		MindRS.Close
		Set MindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT DISTINCT code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm = '" &maxlabsdate& "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('UTPQL') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"
		
		Set mindRS1 = conn_mindh.Execute(sql)
		If MindRS1("result") > -1 Then
		    labresult = mindRS1("result")
		else
		    labresult = MindRS1("result_txt")
		end if	
		MindRS1.Close
		Set MindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =85 " , oConn, 1, 3
			labresult = objRS3("LabValue")
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

	%>
		<tr><td><%=objRS1("LastName")%></td>
			<td><%=MRN%></td>
			<td><%=objRS1("TxDate")%></td>
			<td><%=maxlabsdate%></td>
			<td><%=labresult%></td>
			<td><%=maxOrigin%></td>
			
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