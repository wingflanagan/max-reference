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
					Dim conn_mind
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim MindRS
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim MRN
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim objRS3
					Dim strSQL3
					Dim strOpen
					Dim sql
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim i
					Dim PersonCounter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
		

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>
					
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listBioSpecimenPatientEnrolled "
                    
                        strOpen = strOpen & " where [ConsentV5] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or [ConsentV6.2] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or [ConsentV6.3] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or [ConsentV6.4] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or [ConsentV6.5] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or [ConsentV6.6] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by [ConsentV5] desc,[ConsentV6.2] desc,[ConsentV6.3] desc,[ConsentV6.4] desc,[ConsentV6.5] desc,[ConsentV6.6] desc "
                    
                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Bio Specimen Patient Enrolled</font></center>
						<center><font size=+1>All Patients Enrolled Between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%>  as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>#</th>
<%

PersonCounter = 0
For i = 0 to objRS1.Fields.Count -1%>
<th><a href="../research/BioSpecimenPatientEnrolled.asp?ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

<%next%>
<th>RecCMVAb</th>

<%Do while not objRS1.EOF
Response.write "<tr>"%>
<td>
<%PersonCounter = PersonCounter+1
response.write PersonCounter%>
</td>
<%For i = 0 to objRS1.Fields.Count -1
Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
next%>



<% MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('CMVRES')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"
						
						Set MindRS = conn_mind.Execute(sql) 
					If not MindRS.EOF then response.Write "<td>"&MindRS("result_txt")&"</td>" else response.write "<td>&nbsp;</td>"
						
						MindRS.Close
					Set MindRS = Nothing%>
						
						
						


</tr>

<%objRS1.MoveNext
Loop%>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing
					conn_mind.Close
		            Set conn_mind = Nothing%>
					</p>
	</body>

</html>