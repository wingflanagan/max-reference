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
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%"  >
					<tr>

						<td><font size=+1><b>List of Patients to Verify Insurance as of <%=Date%></b></font></td>
					</tr>
				</table>
				<br>
				<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from qHeartFinanceList "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>




						<table border=1 cellpadding="0" cellspacing="0" width="100%" >
						<th bgcolor="#dbdbdb" align="center"><font color="Red" size=-2>Urgent Flag</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size=-2>Patient <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Verify By <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>U Number</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Nurse</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Type</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>Organ</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>........Insurance.......</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>.....Status.....</th>
						<th bgcolor="#dbdbdb" align="center"><font size=-2>..............Communication..............</th>
						<%Do While not objRS.EOF

						If Len(objRS("InsID"))>0 then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * from max_adm.InsuranceNotes where InsID="&objRS("InsID")&" order by notedate DESC ", Oconn, 1, 3
						End If%>

						<TR>
						<td align="center"><font size=-2><input type=checkbox name="txtFlagIns<%=objRS("InsID")&objRS("ReferralID")%>" value=1 <% If objRS("FlagIns") Then Response.Write "CHECKED"%> ID="Checkbox1"></td>
						<TD align="center"><font size=-2>
						<%If objRS("OrderNum")=2 then%>
						<a href="patient/insurance2.asp?ID=<%=objRS("PatientID")%>">
								 <%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</a>
						<%else%>
						<a href="patient/insurance1.asp?ID=<%=objRS("PatientID")%>">
								 <%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</a>
						<%End If%>
						</TD>
						<TD align="center"><font size=-2><%=objRS("VerifyInsByDate")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("EmployFName")&" "&objRS("EmployLName")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("PatientType")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Organ")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("OrderNum")&" "&objRS("Type")%>
											<%if objRS("Type")="Private Insurance"  then response.Write ":"%>
											<%=" "&objRS("GroupName")%> &nbsp; </font></TD>
						<TD align="center"><font size=-2><%=objRS("HeartPatientStatus")%> &nbsp; </TD>
						<TD >
						<%if Len(objRS("InsID"))>0 then%>
						<%if not objRS1.EOF then%>
							<%response.write "<i>"&objRS1("NoteDate")&" by "&objRS1("EnteredBy")&": </i>"&objRS1("Note")
							objRS1.Movenext
							if not objRS1.EOF then response.write "<br><i>"&objRS1("NoteDate")&" by "&objRS1("EnteredBy")&": </i>"&objRS1("Note")%>
						<%End If%>
						<%end If%>
							&nbsp; </TD>
						</TR>
							<%if Len(objRS("InsID"))>0 then
							objRS1.Close
							Set objRS1 = Nothing
							end If
							objRS.MoveNext

						Loop
						%>
						</table>


		<%

					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing

						oConn.Close
						Set oConn = Nothing%>
			</p>
	</body>

</html>