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
					Dim maxresult
					Dim Counter
					Dim conn_mind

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
objRS1.Open "Select * from importReyesNonIHD order by TxDate, Lastname", oConn,1,3
%>



<table border=1 cellpadding="0" cellspacing="0" width="100%">
	
	
	<th>LastName</th>
	<th>FirstName</th>
	<th>Unum</th>
	<th>TxDate</th>
	<th>LabResult</th>
	
	
	<%Do while not objRS1.EOF


Set objRS3 = conn_mind.Execute("SELECT maxresult = ifnull(min(result),'') FROM vw_lab_batt_result_mcode WHERE   collect_dttm >= date('"&objRS1("Txdate")&"')+date('1 days') and collect_dttm < date('"&objRS1("Txdate")&"')+date('2 days') and test_mcode IN ( 'WALAC') and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' ")
	

	If not objRS3.EOF  then

	%>
		<tr>
			<td><%=objRS1("Lastname")%></td>
			<td><%=objRS1("Firstname")%></td>
			<td><%=objRS1("HospitalNum")%></td>
			<td><%=objRS1("TxDate")%></td>
			
			<td><%=objRS3("maxresult")%></td>
			
			
		</tr>
<%	End If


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