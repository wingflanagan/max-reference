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
					Dim sql
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim MRN
					Dim mindRS
					Dim mindRS1
					Dim mindRSbis
					Dim mindRSbis1
					Dim maxOrigin
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim labresult
					Dim ObjRS
					Dim labresultAfric
					Dim Counter
					Dim maxlabsdate
					Dim maxcollectdatebis
					Dim maxcollectdatebis1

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
	<br><center><font size=+2>UWMC Kidney/Pancreas Transplant Program</font></center>
						<center><font size=+1>New KP Referral Intake List between <%= Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListKPReferral where ReferralDate  between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' "
If Len(Request.Form("txtSort"))>0 then
	If Request.Form("txtSort")="PatientName" then
	strOpen = strOpen & " order by LastName, FirstName "
	Elseif Request.Form("txtSort")="ReferringMD" then
	strOpen = strOpen & " order by ReferringMD, LastName, FirstName "
	Else
	strOpen = strOpen & " order by ReferralDate desc,LastName, FirstName "
	End If
End If


objRS1.Open strOpen , Oconn, 1, 3
Counter=0
	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
<th >#</th>
<%For each ofield in objRS1.Fields%>

<th><font size=-2><%=ofield.name%></th>

<%next%>
              

<th><font size=-2>Labdate</th>
<th><font size=-2>eGFR</th>

<%
Do while not objRS1.EOF
Counter = Counter+1
Response.write "<tr><td>"&Counter&"</td>"

For each ofield in objRS1.Fields
Response.write "<td><font size=-2>"&ofield.value & "</td>"
next%>
<%set objRS = Server.CreateObject("ADODB.Recordset")
					
                	maxlabsdate=""
                	maxOrigin = ""
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
  objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS1("PatientID")&"  and (LabNum =48)  " , oConn, 1, 3
	sql = "SELECT maxDt=isnull(max(b.collect_dttm),'1/1/1900')" & _
		        " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Patient%'" & _
            		" AND t.lab_result_txt not like '%specimen%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('GFRA','EGFRC') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"
            	
		
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = mindRS("maxDt")
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = mindRS1("maxDt")
		
		sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode in ('GFRA','EGFRC') "
	            	
		
		Set mindRSbis = conn_mind.Execute(sql)
		maxcollectdatebis = mindRSbis("maxDt")
		Set mindRSbis1 = conn_mindh.Execute(sql)
		maxcollectdatebis1 = mindRSbis1("maxDt")
		
		If  CDate(maxcollectdate) < CDate(maxcollectdatebis) then maxcollectdate = maxcollectdatebis
		
		If  CDate(maxcollectdate1) < CDate(maxcollectdatebis1) then maxcollectdate1 = maxcollectdatebis1
		 
		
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
	MindRSbis.Close
	Set MindRSbis = Nothing
					MindRSbis1.Close
					Set MindRSbis1 = Nothing				
					
	labresult = ""	
	labresultAfric = ""	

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
            		" AND m.mcode in ('GFRA','EGFRC') "& _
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
            		" AND m.mcode in ('GFRA','EGFRC') "& _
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
            set objRS = Server.CreateObject("ADODB.Recordset")
		    objRS.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =48 " , oConn, 1, 3
			if not objRS.EOF then
			labresult = objRS("LabValue")
			End If
			objRS.Close
			Set objRS = Nothing	    
        
        End If



       

End If
				
										                  
 %>   

<td><font size=-2><%=maxlabsdate %></td>
<td><font size=-2><%=labresult%>&nbsp;</td>

<%
objRS1.MoveNext
Response.write "</tr>"
Loop%>

</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing
					
					conn_mind.Close
					Set conn_mind = Nothing
					
					conn_mindh.Close
					Set conn_mindh = Nothing%>
					</p>
	</body>

</html>
