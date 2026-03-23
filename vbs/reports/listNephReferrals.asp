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
					Dim PersonCounter
					Dim iReason
					PersonCounter = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Nephrology Clinic</font></center>
						<center><font size=+1>Patients Referred to General Nephrology Clinic as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephReferral where ReferralDate>'9/1/2012' order by ReferralDate "
objRS.Open strOpen , Oconn, 1, 3	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>#</th>
						<th  align="center">Date of Ref</th>
						<th  align="center">U#</th>
						<th  align="center">Pt Name</th>
						<th  align="center">Referring MD</th>
						<th  align="center">Name of Clinic</th>
						<th  align="center">Closed Date</th>
						<th  align="center">Waitlist Date</th>
						<th  align="center">Appt. Date/Time</th>
						<th  align="center">MD</th>
						<th  align="center">Referral Reason</th>
						<%Do While not objRS.EOF
								
						PersonCounter = PersonCounter+1%>
						<TR><td><%=PersonCounter%></td>
						<TD align="center"><%=objRS("ReferralDate")%> </TD>
						<TD align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</TD>
						<TD align="center"><%=objRS("MD")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Address1")%> &nbsp; </TD>
						<TD align="center"><%=objRS("PatientNotSeenDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("waitlistDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("ClinicAppointDate")&" "&objRS("ClinicAppointStart")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Name")%> &nbsp; </TD>
						<TD align="center"><%=objRS("ReferralReason")%> &nbsp; </TD>
						</TR>
							<%objRS.MoveNext
					
						Loop%>
						</table>
					<%objRS.Close
					Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
