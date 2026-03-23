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
						<center><font size=+1>Patients Referred to Nephrology Clinic as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephReferral order by Lname, Fname "
objRS.Open strOpen , Oconn, 1, 3	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>#</th>
						<th  align="center">Referring MD</th>
						<th  align="center">NPI#</th>
						<th  align="center">Name of Clinic</th>
						<th align="center">Address</th>
						<th  align="center">Phone</th>
						<th  align="center">Fax</th>
						<th  align="center">Date of Ref</th>
						<th  align="center">U#</th>
						<th  align="center">Pt Name</th>
						<th  align="center">Appt. Date</th>
						<th  align="center">MD</th>
						<th  align="center">Comment</th>
						<%Do While not objRS.EOF
								
						PersonCounter = PersonCounter+1%>
						<TR><td><%=PersonCounter%></td>
						<TD align="center"><%=objRS("MD")%> &nbsp;</TD>
						<TD align="center"><%=objRS("NPI")%> &nbsp; </TD>
						<TD align="center"><%if len(objRS("Address2"))>0 then response.Write objRS("Address1") else response.Write objRS("Address1")&", "&objRS("City")&", "&objRS("Zip")%> &nbsp; </TD>
						<TD align="center"><%if Len(objRS("Address2"))>0 then response.Write objRS("Address2")&", "&objRS("City")&", "&objRS("Zip")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Phone")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Fax")%> &nbsp; </TD>
						<TD align="center"><%=objRS("ReferralDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</TD>
						<TD align="center"><%=objRS("ClinicAppointDate")%> &nbsp; </TD>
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
