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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")
			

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

objRS1.Open "Select * from ViewQueryMindLabs ", oConn,1,3
%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<th>PatientID</th>
	<th>U#</th>
	<th>Participant ID</th>
	<th>TxDate</th>
	<th>DateRequested</th>
	<th>Lab</th>
	<th>LabResult</th>
	<th>LabDate</th>
	<th>range</th>
	<th>Type</th>
	<th>flag</th>
	<th>note#</th>
<%Do while not objRS1.EOF



'objRS3.open "SELECT pat_no, code=trim(test_mcode),sequence=sv_seq, abn_flag, result, collect_dttm, test_units, batt_mcode, batt_mcode_label, ref_range FROM vw_lab_batt_result_mcode WHERE test_mcode='LPASE'  and (pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"') order by pat_no asc,collect_dttm desc ",conn_tatyana ,1,3
'objRS3.open "SELECT lab_batt.specimen_type , note_no, lab_batt.collect_dttm, result=lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode), vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE  lab_result_txt.note_no=0 and vw_lab_result_mcode.mcode IN ('TOXA', 'TOXD','CDAG','CDTXB', 'CTAB') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' and lab_batt.collect_dttm > dateadd(d,5,'"&objRS1("Txdate")&"') and lab_batt.collect_dttm < dateadd(d,95,'"&objRS1("Txdate")&"') ",conn_tatyana,1,3
					
Set objRS3 = conn_tatyana.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE   collect_dttm < '"&objRS1("Txdate")&"' and collect_dttm > dateadd(d,-7,'"&objRS1("Txdate")&"') and test_mcode IN ( 'PROINR', 'BIL','CRE','ALB') and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' ")
							
	
Do while not objRS3.EOF 
	
	If Len(objRS3("collect_dttm"))>0 then

	%>
		<tr>	<td><%=objRS1("PatientID")%></td>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("Lastname")%></td>
			<td><%=objRS1("TxDate")%></td>
			<td><%=objRS1("TxDate")%></td>
			<td><%=objRS3("code")%></td>
			<td><%=objRS3("result")%></td>
			<td><%=objRS3("collect_dttm")%></td>
			<td><%=objRS3("ref_range")%></td>
			<td></td>

			<td></td>
			<td></td>
			
		</tr>
<%	End If
objRS3.MoveNext
Loop

objRS3.Close
Set objRS3 = Nothing

objRS1.MoveNext
Loop%>
</table>


<%objRS1.Close
Set objRS1 = Nothing


					

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>