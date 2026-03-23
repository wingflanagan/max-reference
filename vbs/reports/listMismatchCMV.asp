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
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim conn_amalga
					Dim MRN
					Dim SQL
					Dim amalgaRS

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1
					
					

					%>

<%
		Set objRS1 = Server.CreateObject("ADODB.recordset")
		objRS1.Open "Select* from max_adm.listMismatchCMV order by TxDate ", oConn, 1, 3
			

	%>
<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Liver Transplant Recipients CMV D+/R- within the last 4 Months as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Tx Date</th>
<th>Lastname</th>
<th>Firstname</th>
<th>HospitalNum</th>
<th>Liver Donor CMV</th>
<th>Recipient CMVAb</th>
<%Do while not objRS1.EOF


		%>
<tr>
    <td><%=objRS1("TxDate")%>&nbsp;</td>
    <td><%=objRS1("Lastname")%>&nbsp;</td>
    <td><%=objRS1("Firstname")%>&nbsp;</td>
    <td><%=objRS1("HospitalNum")%>&nbsp;</td>
    <td><%=objRS1("LDonorCMV")%>&nbsp;</td>
    <td><%=objRS1("CMVAb")%>&nbsp;</td>
   
<%
objRS1.MoveNext
Loop%>

</table>



<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
