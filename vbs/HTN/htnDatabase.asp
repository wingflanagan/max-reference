<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>



				<td valign="top" width="597">

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput



				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")

					%>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr>
						<td align=center><font color="#191995" size=3><b>List of Non-Authenticated HTN Patients</b></font></td>
					</tr>
					<% 
					'<tr>
					'	<td align=center><a href=allhtnDatabase.asp target=_blank>HTN Data for Excel</a></td>
					'</tr>
					%>
					</table><br>
					<%	Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from qHTNClinic where AuthenticatedDate IS NULL and status<>'Cancelled' and status<>'Note Created' and status<>'No Show' and VisitDate>'12/1/2007'  order by VisitDate desc, Lastname "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

					<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Patient</th>
						<th bgcolor="#dbdbdb" align="center">UW Number#</th>
						<th bgcolor="#dbdbdb" align="center">DOB</th>
						<th bgcolor="#dbdbdb" align="center">Gender</th>
						<th bgcolor="#dbdbdb" align="center">DOS</th>
						<th bgcolor="#dbdbdb" align="center">Appoint</th>
						<th bgcolor="#dbdbdb" align="center">Status</th>
						<th bgcolor="#dbdbdb" align="center">Authenticate</th>
						<%Do While not objRS.EOF%>

						<TR>
						<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=vis&page=vbs/HTN/Clinics.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS("DOB")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Gender")%> &nbsp; </TD>
						<TD align="center"><%=objRS("VisitDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("ClinicType")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
						<TD align="center"><a href="note.asp?ID=<%=objRS("PatientID")%>">
										Preview Note</a></TD>
						</TR>
							<%objRS.MoveNext
							Loop%>

						</table>



					<%objRS.Close
					Set objRS = Nothing


					oConn.Close
					Set oConn = Nothing
		%>


					</td>
			</tr>
		</table>
	</body>

</html>

