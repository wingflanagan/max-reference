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
					Dim adDate
					Dim adParamInput
					Dim objRSIm
					Dim adCmdText
					Dim objCmd2
					Dim objRS4bis
					Dim objCmd
					Dim objRSMed
					Dim ofield
					Dim strSQL
					Dim strSQL2
					Dim ObjRS2
					Dim iReason
					Dim objRSTx
					Dim objRS1
					Dim objRS3
					Dim objRS6
					Dim objRS5
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")


					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1



					%>

<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Patients on Protocol <%=Request.Form("txtType") %> as of <%=Date%> </font></center>
						<br>
						<br>

			<h3><%=Request.Form("txtType") %></h3>
						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * From listProtocols Where Type='"&Request.Form("txtType")&"' order by StartDate Desc"
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<th  bgcolor="#dbdbdb" align="center" ><font size=-2>StartDate</th>
						<th  bgcolor="#dbdbdb" align="center" ><font size=-2>StopDate</th>
						<th  bgcolor="#dbdbdb" align="center" ><font size=-2>Patient</th>
						<th  bgcolor="#dbdbdb" align="center" ><font size=-2>U#</th>
						<th  bgcolor="#dbdbdb" align="center"><font size=-2>Comment</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med1</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med1 Dose</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med2</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med2 Dose</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med3</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med3 Dose</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med4</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Med4 Dose</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Other</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Other Dose</th>
						<%Do While not objRS.EOF
						%>


						<TR>
						<TD align="center"><font size=-2><%=objRS("StartDate")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("StopDate")%> &nbsp; </TD>
						<TD align="center"><font size=-2><b><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</TD>
						<TD align="center"><font size=-2><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("OtherType")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med1")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med1Dose")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med2")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med2Dose")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med3")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med3Dose")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med4")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Med4Dose")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("OtherMed")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("OtherDose")%> &nbsp; </TD>
						</TR>
						<%objRS.MoveNext

						

						Loop%>
						</table>

					<%objRS.Close
					Set objRS = Nothing

					%>
		

					

					<%oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
