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
					Dim strOpen
					Dim conn_mindh 
					Dim conn_mind
					Dim objParm
					Dim ObjRS
					Dim ObjRS3
					Dim adText
					Dim Counter
					Dim conn_amalga
					Dim MRN
					Dim SQL
					Dim MindRS
					Dim labresult
					Dim MindRS1
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim maxlabsdate
					Dim maxOrigin
					Dim Umaxlabsdate
					Dim UmaxOrigin
					Dim Ulabresult
					Dim Lmaxlabsdate
					Dim LmaxOrigin
					Dim Llabresult
					Dim maxlabdate
					Dim amalgaRS
					Dim Umaxlabdate
					Dim Lmaxlabdate 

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

<%
		Set objRS1 = Server.CreateObject("ADODB.recordset")
		objRS1.Open "Select* from max_adm.listKPPostBK order by TxDate, Lastname ", oConn, 1, 3
			

	%>
<br><center><font size=+2>UWMC Kidney/Pancreas Transplant Program</font></center>
						<center><font size=+1>Recipient's BKV and Leflunomide Last Result as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Tx Date</th>
<th>Lastname</th>
<th>Firstname</th>
<th>HospitalNum</th>
<th>Last Positive BK</th>
<th>BK Result</th>
<th>Last BK</th>
<th>BK Result</th>
<th>Last Leflunomide</th>
<th>Leflunomide</th>
<%Do while not objRS1.EOF

        'Find the BK  serum last Labs date 

		set objRS = Server.CreateObject("ADODB.Recordset")
					
        maxlabsdate=""
        maxOrigin = ""
        maxlabdate =""
        MRN = "U" & Replace(objRS1("HospitalNum"),"-","")


		objRS.Open "Select labvalue, labDate From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate>'" & objRS1("TxDate") & "' and (LabNum=44 or LabNum=43) order by LabDate desc  " , oConn, 1, 3
		If objRS.EOF then
		maxlabdate = "1/1/1900"
		Else
		maxlabdate = objRS("labDate")
		End If
					
		sql = "SELECT maxDt=l.collect_dttm, l.result" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result not like '%No%'" & _
		" AND l.result IS NOT NULL " & _
		" AND l.collect_dttm > '" & objRS1("TxDate") & "'" & _
		" AND l.test_mcode in ('BKVQNR','UBKQNR') "& _
		" ORDER BY l.collect_dttm desc "
		Set mindRS = conn_mind.Execute(sql)
		If mindRS.EOF then
		maxcollectdate = "1/1/1900"
		Else
		maxcollectdate = mindRS("maxDt")
		End If
		Set mindRS1 = conn_mindh.Execute(sql)
		If mindRS1.EOF then
		maxcollectdate1 = "1/1/1900"
		Else
		maxcollectdate1 = mindRS1("maxDt")
		End If			


		If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(maxlabdate) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		  labresult = mindRS("result")
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(maxlabdate) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		 labresult = mindRS1("result")
		Elseif not objRS.EOF then
		  maxlabsdate = maxlabdate
		  maxOrigin = "Ext"
		  labresult = objRS("labvalue")
		Else
		maxlabsdate = ""
		  maxOrigin = ""
		  labresult = ""
		End If


					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing
		

'Find the BK urine last Labs date 

		set objRS = Server.CreateObject("ADODB.Recordset")
		maxcollectdate = ""
		maxcollectdate1 = ""			
        Umaxlabsdate=""
        UmaxOrigin = ""
        Umaxlabdate = ""
       

		objRS.Open "Select labvalue, labDate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabDate>'" & objRS1("TxDate") & "' and (LabNum=44 or LabNum=43) order by LabDate desc  " , oConn, 1, 3
		If objRS.EOF then
		Umaxlabdate = "1/1/1900"
		Else
		Umaxlabdate = objRS("labDate")
		End If
		
					
		sql = "SELECT maxDt=l.collect_dttm, l.result" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.collect_dttm > '" & objRS1("TxDate") & "'" & _
		" AND l.test_mcode in ('BKVQNR','UBKQNR') "& _
		" ORDER BY l.collect_dttm desc "
		Set mindRS = conn_mind.Execute(sql)
		If mindRS.EOF then
		maxcollectdate = "1/1/1900"
		Else
		maxcollectdate = mindRS("maxDt")
		End If
		Set mindRS1 = conn_mindh.Execute(sql)
		If mindRS1.EOF then
		maxcollectdate1 = "1/1/1900"
		Else
		maxcollectdate1 = mindRS1("maxDt")
		End If			


		If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(Umaxlabdate) Then
		  Umaxlabsdate = maxcollectdate
		  UmaxOrigin = "UW"
		  Ulabresult = mindRS("result")
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(Umaxlabdate) Then
		 Umaxlabsdate = maxcollectdate1
		 UmaxOrigin = "H"
		 Ulabresult = mindRS1("result")
		Elseif not objRS.EOF then
		  Umaxlabsdate = Umaxlabdate
		  UmaxOrigin = "Ext"
		  Ulabresult = objRS("labvalue")
		Else
		  Umaxlabsdate = ""
		  UmaxOrigin = ""
		  Ulabresult = ""
		End If


					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing
					
		

'Find the Leflunomide last Labs date 

		set objRS = Server.CreateObject("ADODB.Recordset")
		maxcollectdate = ""
		maxcollectdate1 = ""			
        Lmaxlabsdate=""
        LmaxOrigin = ""
        Lmaxlabdate = ""
       

		objRS.Open "Select labvalue, labDate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum=45 order by LabDate desc  " , oConn, 1, 3
		If objRS.EOF then
		Lmaxlabdate = "1/1/1900"
		Else
		Lmaxlabdate = objRS("labDate")
		End If
		
					
		sql = "SELECT maxDt=l.collect_dttm, l.result" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='RLEFM' "& _
		" ORDER BY l.collect_dttm desc "
		Set mindRS = conn_mind.Execute(sql)
		If mindRS.EOF then
		maxcollectdate = "1/1/1900"
		Else
		maxcollectdate = mindRS("maxDt")
		End If
		Set mindRS1 = conn_mindh.Execute(sql)
		If mindRS1.EOF then
		maxcollectdate1 = "1/1/1900"
		Else
		maxcollectdate1 = mindRS1("maxDt")
		End If			


		If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(Lmaxlabdate) Then
		  Lmaxlabsdate = maxcollectdate
		  LmaxOrigin = "UW"
		  Llabresult = mindRS("result")
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(Lmaxlabdate) Then
		 Lmaxlabsdate = maxcollectdate1
		 LmaxOrigin = "H"
		 Llabresult = mindRS1("result")
		Elseif not objRS.EOF then
		  Lmaxlabsdate = Lmaxlabdate
		  LmaxOrigin = "Ext"
		  Llabresult = objRS("labvalue")
		Else
		  Lmaxlabsdate = ""
		  LmaxOrigin = ""
		  Llabresult = ""
		End If


					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing
					
				



	If Len(maxlabsdate)>0 then%>
<tr>
    <td><%=objRS1("TxDate")%>&nbsp;</td>
    <td><%=objRS1("Lastname")%>&nbsp;</td>
    <td><%=objRS1("Firstname")%>&nbsp;</td>
    <td><%=objRS1("HospitalNum")%>&nbsp;</td>
    <td><%=maxlabsdate%>&nbsp;</td>
    <td><%=labresult%>&nbsp;</td>
    <td><%=Umaxlabsdate%>&nbsp;</td>
    <td><%=Ulabresult%>&nbsp;</td>
    <td><%=Lmaxlabsdate%>&nbsp;</td>
    <td><%=Llabresult%>&nbsp;</td>
   
<%End If
objRS1.MoveNext
Loop%>

</table>



<%'Close and dereference database objects
objRS1.Close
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
