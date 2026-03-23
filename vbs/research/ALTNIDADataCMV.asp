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
					Dim MRN
					Dim result
					Dim resultDate
					Dim MindRS
					Dim MindRS1
					Dim MindRS2
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim ObjRS3
					Dim adText
					Dim SQL
					Dim Counter
					Dim conn_mind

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

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from max_adm.viewPerkinsQualityBook order by  Lastname ", oConn,1,3

%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>Lastname</th>
	<th>Firstname</th>
	<th>U#</th>
	<th>TxDate</th>
	<th>LabDate</th>
	<th>LabType</th>
	<th>Specimen</th>
	<th>Result</th>

	
<%Do while not objRS1.EOF

MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_batt.specimen_type, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE collect_dttm <= dateadd(d,1,'"&objRS1("TxDate")&"') AND collect_dttm >= dateadd(d,-1,'"&objRS1("TxDate")&"')  AND note_no=0 AND vw_lab_result_mcode.mcode IN ('CULT','WNDANC','SDES','GS') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc")

														

Do while not MindRS.EOF %>
		<tr><td><%=objRS1("LastName")%></td>
		    <td><%=objRS1("FirstName")%></td>
		   	<td><%=MRN%></td>
		   	
			<td><%=objRS1("TxDate")%></td>
			
			<td><%=MindRS("collect_dttm")%></td>
			<td><%= MindRS("code")%></td>
			<td><%= MindRS("specimen_type")%></td>
			<td><%=MindRS("lab_result_txt")%></td>
		</tr>
<%	MindRS.MoveNext
Loop

MindRS.Close
Set MindRS = Nothing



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