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
					Dim objRS1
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
                    Dim apptDt
                    Dim sql
                    Dim MindRS
                    Dim conn_mind


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")
				
				

					%>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr>
						<td ><font color="#191995" size=3><b>Hepatology Plan of Care Patient List</b></font></td>
					</tr>
					
					</table><br>
					<%	Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						 if Request.QueryString("ORD")="PA" then
						 strSQL = "Select * from max_adm.qHepTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL  order by Lastname, Firstname "
						 Elseif Request.QueryString("ORD")="SOT" then
						 strSQL = "Select * from max_adm.qHepTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL  order by InitialDate , Lastname, Firstname "
						 Elseif Request.QueryString("ORD")="PROV" then
						 strSQL = "Select * from max_adm.qHepTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL  order by ProviderName, InitialDate desc, Lastname "
						 Else
						 strSQL = "Select * from max_adm.qHepTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL  order by InitialDate desc, Lastname "
						 End If
						
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hep&page=vbs/Hepatology/HepTreatmtList.asp_ORD=PA><font size="-1">Patient Name</font></a></TD>
						<TD bgcolor="#dbdbdb" align="center"><font size="-1"><b>UHostipal Number</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hep&page=vbs/Hepatology/HepTreatmtList.asp_ORD=SOT><font size="-1">Start of Treatment</font></a></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Status</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Dx</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hep&page=vbs/HCVTreatmt/HepTreatmtList.asp_ORD=PROV><font size="-1">Provider</font></a></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Nurse</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><i><b>Next Due Clinic</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Next Clinic Scheduled</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Comments</TD>
						<%Do While not objRS.EOF
						
												
						 ' get scheduled appt date
				                     sql = "SELECT min(appt_start_dttm)" & _
				                      " FROM appt_sch" & _
				                     " WHERE pat_no = 'U" & replace(objRS("HospitalNum"),"-","") & "'" & _
				                      " AND appt_poc IN ('032')" & _
				                        " AND rev_status = 'A'" & _
				                     " AND appt_status = 'SCH'"
				                     Set MindRS = conn_mind.Execute(sql)
				                     If Not MindRS.EOF Then
				                     apptDt = MindRS(0)
				                    Else
				                    apptDt = ""
				                  End If
				                  MindRS.Close
				                  Set MindRS = Nothing
						
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						    strSQL1 = "Select * from max_adm.HepTreatScreen Where VisitType ='Clinic' and HepID =" &objRS("HepID") &" and ActualDate is Null order by DueDate desc, ActualDate desc   "
						    objRS1.Open strSQL1, oConn,1 , 3
						%>

						<TR>
						<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hep&page=vbs/Hepatology/Plan.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><font size="-2"><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><font size="-2"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("InitialDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("TreatmtStatus")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("TreatmtType")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("ProviderName")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("EmployFName")%> &nbsp; </TD>
						<TD align="center"><font size="-2" color="red"><i><%if not objRS1.EOF then response.write objRS1("DueDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2" color="green"><%=apptDt%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("Comments")%> &nbsp; </TD>
						</TR>
							<%
							
					        objRS1.Close
					        Set objRS1 = Nothing
					        
							objRS.MoveNext
							Loop%>

						</table>



					<%objRS.Close
					Set objRS = Nothing
                    
                    conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing
		%>


					</td>
			</tr>
		</table>
	</body>

</html>

