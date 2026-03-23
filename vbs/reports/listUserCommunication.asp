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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					'Verify user access rights
					Dim UserRS
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

				


					%>
	<br><center><font size=+2>UWMC Kidney Transplant Program</font></center>
						<center><font size=+1>List of MAX Communications on <%=Request.form("txtStart")%> for <%=UserRS("UserName") %> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

strOpen = "Select * from max_adm.listUserCommunication where (CreationDate between '"&Request.form("txtStart")&"' and DateAdd(day,1,'"&Request.form("txtStart")&"')) and EmployeeLogin ='" &Session("user_id")& "' order by CreationDate "


objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th><font size=-2>UserName</th>
<th><font size=-2>Message Posted</th>
<th><font size=-2>PatientName</th>
<th><font size=-2>MRN</th>
<th><font size=-2>Type</th>
<th><font size=-2>Message</th>
<%
Do while not objRS1.EOF%>
<tr>
    <td><font size=-2><%=objRS1("EmployFName")&" "&objRS1("EmployLName")%>&nbsp;</td>
    <td><font size=-2><%=objRS1("CreationDate")%>&nbsp;</td>
    <td><font size=-2><%=objRS1("LastName")&", "&objRS1("FirstName")%>&nbsp;</td>
    <td><font size=-2>U<%=Replace(objRS1("HospitalNum"),"-","")%></td>
    <td><font size=-2><%=objRS1("Type")%>&nbsp;</td>
    <td><font size=-2><%=Replace(objRS1("Message"),vbCrLf,"<BR>")%>&nbsp;</td>
</tr>
<%objRS1.MoveNext

Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                    UserRS.Close
					Set UserRS = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
