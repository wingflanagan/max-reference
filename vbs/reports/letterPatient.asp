<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
		
		<script type="text/javascript">
function changeText(){ 
document.forms[0].text.style.cssText = "font-weight: bold"; 
} 
</script>
		
		
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim strOpen
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objRS = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from PatientDemographic"
strOpen = strOpen & " where PatientID='"&Request.QueryString("ID")&"' "
objRS.Open strOpen , Oconn, 1, 3
	

					If not objRS.EOF then%>
						</p>
						<br>
						<br>
						<br>
						<br>
					
						<br>
						<br>
					    <br>
						<br>
						<br><b><%=UCase(objRS("FirstName")&" "& objRS("LastName"))%>
						<br><%=UCase(objRS("Address")&" "&objRS("Address2"))%>
						<br><%=UCase(objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext"))%>
						<br>
						<br />
						<br />
						<br />
						<textarea rows="40" cols="75" style="font-weight: bold"></textarea>
						
				<%	End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
									oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
