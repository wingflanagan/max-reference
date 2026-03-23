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
					Dim MindRS
					Dim MindRS1
					Dim apptStatus
					Dim conn_mind,conn_mindh
					Dim iReason
					Dim compareDate
					Dim sql
					Dim apptDt
					compareDate = 1/1/1900
					PersonCounter = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
			


					%>
	<br><center><font size=+2>UWMC Liver and Kidney/Pancreas Transplant Program</font></center>
						<center><font size=+1>Pre Transplant Patients Tested Negative with CMVAb, List as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

strOpen = "Select * from max_adm.ListPreTxCMVNEG order by organ, patientstatus "
objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>#</th>
						<th  align="center"><font size="-1">Organ</th>
						<th  align="center"><font size="-1">Patient Status</th>
						<th  align="center"><font size="-1">Patient Name</th>
						<th  align="center"><font size="-1">U#</th>
						<th  align="center"><font size="-1">CMVAb</th>
						<th  align="center"><font size="-1">Next Tx EPIC Appoint.</th>
						
						<%Do While not objRS1.EOF
						
						' get scheduled appt date
				                     sql = "SELECT min(appt_start_dttm)" & _
				                      " FROM appt_sch" & _
				                     " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				                      " AND appt_poc IN ('046','536','538','535','545','564','565','534','544','537')" & _
				                        " AND rev_status = 'A'" & _
				                     " AND appt_status = 'SCH'"
				                     Set MindRS = conn_mind.Execute(sql)
				                     If Not MindRS.EOF Then
				                     apptDt = MindRS(0)
				                    Else
				                    apptDt = ""
				                  End If
				                  MindRS.Close
				                  Set MindRS = Nothing%>
						
						<%PersonCounter = PersonCounter+1%>
						
						<TR>
						<td width="5%" align="center"><font size="-2"><%=PersonCounter%></td>
						<TD width="15%" align="center"><font size="-2"><%=objRS1("Organ")%> &nbsp; </TD>
						<TD width="15%" align="center"><font size="-2"><%=objRS1("PatientStatus")%> &nbsp; </TD>
						<TD width="15%" align="center"><font size="-2"><%=objRS1("Lastname")&", "&objRS1("Firstname")%> &nbsp; </TD>
						<TD width="10%" align="center"><font size="-2"><%=objRS1("HospitalNum")%> &nbsp; </TD>
						<TD width="10%" align="center"><font size="-2"><%=objRS1("CMVAb")%> &nbsp; </TD>
						<TD width="35%" align="center"> <font size="-2"><%=apptDt%>&nbsp; </TD>
						</TR>
						<%
				objRS1.MoveNext
					
						Loop
												
						%>
						</table>					
	
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                    conn_mind.Close
					Set conn_mind = Nothing
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>

