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
					Dim conn_mind
					Dim result
                	Dim labdate

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")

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
objRS1.Open "Select * from max_adm.viewBigginsKTxLiverDisease ", oConn,1,3
%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
    <th>TxDate</th>
	<th>Lastname</th>
	<th>Firstname</th>
	<th>U#</th>
	<th>Lab</th>
	<th>LabResult</th>
	<th>LabDate</th>
	
<%Do while not objRS1.EOF
 result=""
 labdate=""	

Set objRS3 = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE collect_dttm > date('"&objRS1("DischargeDate")&"')-date('7 days') and collect_dttm < date('"&objRS1("DischargeDate")&"')+date('7 days')  and test_mcode IN ('NA','CRE','BIL','PLT','AST','ALT','ALB' ) and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' ORDER BY collect_dttm desc")
								
	
do while not objRS3.EOF 
	
	If Len(objRS3("collect_dttm"))>0 and Len(objRS3("result"))>0 then

	%>

<tr><td><%=objRS1("TxDate")%></td>
		    <td><%=objRS1("Lastname")%></td>
			<td><%=objRS1("Firstname")%></td>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS3("code")%></td>
			<td><%=objRS3("result")%></td>
			<td><%=objRS3("collect_dttm")%></td>
			
		</tr>


<%End If

objRS3.MoveNext
Loop

objRS3.Close
Set objRS3 = Nothing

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