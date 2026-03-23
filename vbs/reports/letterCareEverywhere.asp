<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
	
		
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
objRS.Open strOpen , Oconn, 1, 3%>
	

<script language="JavaScript">
	
	function printerfriendly() {
childWin = open("", "childWin", "toolbar,scrollbars,menubar,status,innerwidth=300,innerheight=200");
		
	var text = document.theform.text.value;
	childWin.document.write("<center><b><font size=+2>CARE EVERYWHERE DOCUMENT</font></b></center><br><br>");
	childWin.document.write(text);
	}
	</script>


					<%If not objRS.EOF then%>
						
<center><b><font size=+2>CARE EVERYWHERE DOCUMENT</font></b></center>
					
<form name="theform" action="">
<textarea name="text" rows="50" cols="80">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<%=objRS("Lastname")&", "& objRS("Firstname")%>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;U#: <%=objRS("HospitalNum")%>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;DOB: <%=objRS("DOB")%><br><br>

Copied text goes here. Use <br><br> for add a line break.
</textarea>
</form>


	<a href="#" onclick="printerfriendly()">Click here if not all the text is showing in the window above</a>
	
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
