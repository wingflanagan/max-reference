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
					Dim objRS2
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim objParm1
					Dim objRS1
					Dim objRS3
					Dim strSQL3
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim i
					Dim MRN
					Dim PersonCounter
					Dim conn_mind
					Dim sql
					Dim MindRS

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>
					
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listBioSpecimenLH "
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by PtIDNumber "
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3
                   
                   
                   Set objRS2 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listBioSpecimenLK "
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by PtIDNumber "
                    End If
                    objRS2.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Multi-Organ Transplant Bio Specimen</font></center>
						<center><font size=+1>Available Specimen And Medical Diagnosis as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">

<%

PersonCounter = 0
For i = 0 to 5%>
<th><a href="../research/BioSpecimenPatientLung.asp?ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

<%next%>
<th>RecCMVAb</th>
<%For i = 7 to objRS1.Fields.Count -1%>
<th><a href="../research/BioSpecimenPatientLung.asp?ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

<%next%>

<%Do while not objRS1.EOF
Response.write "<tr>"%>

<%
For i = 0 to 5
Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
next

MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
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
            		" AND b.collect_dttm < '" &objRS1("TxDate") &"'"& _
            		" AND m.mcode IN ('CMVRES')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

Set MindRS = conn_mind.Execute(sql)


If not MindRS.EOF then
Response.write "<td>"&MindRS("result_txt")&" &nbsp;</td>"
else
Response.write "<td>"& objRS1("RecCMVAb")&" &nbsp;</td>"
end if

MindRS.Close
Set MindRS = Nothing

For i = 7 to objRS1.Fields.Count -1
Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop

objRS1.Close
Set objRS1 = Nothing




Do while not objRS2.EOF
Response.write "<tr>"%>

<%For i = 0 to objRS2.Fields.Count -1
Response.write "<td>"&objRS2.Fields(i).value & "&nbsp;</td>"
next
objRS2.MoveNext
Response.write "</tr>"
Loop%>
</table>


<%'Close and dereference database objects
objRS2.Close
Set objRS2 = Nothing

conn_mind.Close
		Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>