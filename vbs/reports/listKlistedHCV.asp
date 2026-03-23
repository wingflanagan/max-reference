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
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim conn_mind
					Dim  conn_mindh
					Dim sql
					Dim MindRS
					Dim MindRS1
					Dim Numresult
					Dim Numresult1
					Dim MRN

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
	<br><center><font size=+2>UWMC Kidney Transplant Program</font></center>
						<center><font size=+1>Patients Waitlist with HCV as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

strOpen = "Select * from max_adm.ListKListedHCV order by EmployLName, PatientStatus, ABO "


objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><font size=-2><%=ofield.name%></th>
<%next%>
<th><font size=-2>Mind HCVRNA</th>
<%
Do while not objRS1.EOF
MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
sql = "SELECT DISTINCT code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('HCQNR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"

						Set MindRS = conn_mind.Execute(sql)
						Set MindRS1 = conn_mindh.Execute(sql)

                  if not MindRS.EOF then
                    if  MindRS("result")="-1"  then 
                  Numresult = ""
                  else
                  Numresult = MindRS("result")
                    End If
                  End if  
                    
                    if not MindRS1.EOF then
                    if MindRS1("result")="-1"  then 
                  Numresult1 = ""
                  else
                  Numresult1 = MindRS1("result")
                    End If
                    End if

Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td><font size=-2>"&ofield.value & "&nbsp;</td>"
next%>
<td><font size=-2><%If not MindRS.EOF then response.Write Numresult&" "&MindRS("result_txt") else if not MindRS1.EOF then response.Write Numresult1&" "&MindRS1("result_txt")%>&nbsp;</td>

<%objRS1.MoveNext
Response.write "</tr>"
Loop


MindRS.Close
							Set MindRS = Nothing
							MindRS1.Close
							Set MindRS1 = Nothing%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

conn_mind.Close
		Set conn_mind = Nothing

		conn_mindh.Close
		Set conn_mindh= Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
