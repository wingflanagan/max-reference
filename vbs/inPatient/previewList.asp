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
						<center><font size=+1>Admitted Patients as of <%=Date%> </font></center>
						<br>
						<br>

			<h3>Liver Program</h3>
						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from qLiverInPatient where Reason<>'Consult' order by RoomNum"
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<th  bgcolor="#dbdbdb" align="center" width="13%"><font size=-2>Patient</th>
						<th  bgcolor="#dbdbdb" align="center" width="8%"><font size=-2>U#</th>
						<th  bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>Yr</th>
						<th  bgcolor="#dbdbdb" align="center" width="15%"><font size=-2>Ref. Phys.</th>
						<th bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>Rm #</th>
						<th bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>HD</th>
						<th bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>POD</th>
						<th bgcolor="#dbdbdb" align="center" width="10%"><font size=-2>Immuno</th>
						<th bgcolor="#dbdbdb" align="center" width="12%"><font size=-2>Meds</th>
						<th bgcolor="#dbdbdb" align="center" width="15%"><font size=-2>Diagnoses & Procedures</th>
						<th bgcolor="#dbdbdb" align="center" width="15%"><font size=-2>Notes & Plans</th>
						<%Do While not objRS.EOF
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qPhysicians Where PatientID =" & objRS("PatientID") &" "
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, oConn,1 , 3

					Set objRSTx = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select TxDate from Transplants Where PatientID =" & objRS("PatientID") &" order by TxDate desc "
					'Open the recordset getting the patient details
					objRSTx.Open strSQL, oConn,1 , 3

					Set objRSIm = Server.CreateObject("ADODB.Recordset")
					objRSIm.Open "Select Immuno From Immunosup Where PatientID="&objRS("PatientID")&" and StopDate is Null" , oConn, 1, 3

					Set objRSMed = Server.CreateObject("ADODB.Recordset")
					objRSMed.Open "Select Medication From Medication Where PatientID="&objRS("PatientID")&" and StopDate is Null" , oConn, 1, 3%>

						<TR><%If objRS("Reason")="Pre-transplant complication" Then
							 iReason=1
							ElseIf objRS("Reason")="Transplant" Then
							iReason=2
							ElseIf objRS("Reason")="Post-transplant complication" Then
							iReason=3
							ElseIf objRS("Reason")="Donor" Then
							iReason=4
							Else
							iReason=5
							End If%>
						<TD align="center"><font size=-2><b>
								 <%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</TD>
						<TD align="center"><font size=-2><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=Round((Date()-objRS("DOB"))/365.25,0)%><%=objRS("Gender")%> &nbsp; </TD>
						<TD align="center" ><font size=-2><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "& objRS2("State")&" "&objRS2("Zip")%> &nbsp;</TD>
						<TD align="center"><font size=-2><%=objRS("RoomNum")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=Round(Date()-objRS("AdmitDate"),0)%> &nbsp; </TD>
						<TD align="center"><font size=-2><%If not objRSTx.EOF then Response.write Round(Date()-objRSTx("TxDate"),0)%> &nbsp; </TD>
						<TD align="center"><font size=-2><%Do While not objRSIm.EOF Response.write objRSIm("Immuno")&", "%>
						<%objRSIm.MoveNext
						Loop%> &nbsp; </TD>
						<TD align="center"><font size=-2><%Do While not objRSMed.EOF Response.write objRSMed("Medication")&", "%>
						<%objRSMed.MoveNext
						Loop%> &nbsp; </TD>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&objRS("PatientID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&Date()&"' order by ServiceDate" , oConn, 1, 3%>

							<TD align="center"><font size=-2> <%=objRS("Indication")&"."%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<%if not objRS3.EOF then response.write objRS3("CPT")&" "&objRS1("ServiceDate")&"."%>
							<%objRS3.Close
							Set objRS3 = Nothing
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<%if not objRS4bis.EOF then response.write objRS4bis("CPT")&" "&objRS1("ServiceDate")&". "%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<%if not objRS5.EOF then response.write objRS5("CPT")&" "&objRS1("ServiceDate")&". " %>
							<%objRS5.Close
							Set objRS5 = Nothing
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<%if not objRS6.EOF then response.write objRS6("CPT")&" "&objRS1("ServiceDate")&". "%>
							<%objRS6.Close
							Set objRS6 = Nothing
							End If

							If Len(objRS1("Other"))>0 Then%>
							<%=objRS1("Other")&" "&objRS1("ServiceDate")&". "%>
							<%End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&objRS("PatientID")&" and TxDate>='"&objRS("AdmitDate")&"' order by TxDate" , oConn, 1, 3%>


						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write objRS1("LiverType")&" Liver transplant "&objRS1("TxDate")&". "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write objRS1("KidneyType")&" Kidney transplant "&objRS1("TxDate")&". "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write objRS1("PancreasType")&" Pancreas transplant "&objRS1("TxDate")&". "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

							&nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Impression")&". "&objRS("Plan")%> &nbsp; </TD>
						</TR>
							<%objRS.MoveNext
							objRSIm.Close
					Set objRSIm = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRSMed.Close
					Set objRSMed = Nothing
					objRSTx.Close
					Set objRSTx = Nothing
						Loop%>
						</table>

					<%objRS.Close
					Set objRS = Nothing
				%>

					<h3>Kidney/Pancreas Program</h3>
					<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from qKPInPatient where Reason<>'Consult' order by RoomNum"
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<th  bgcolor="#dbdbdb" align="center" width="13%"><font size=-2>Patient</th>
						<th  bgcolor="#dbdbdb" align="center" width="8%"><font size=-2>U#</th>
						<th  bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>Yr</th>
						<th  bgcolor="#dbdbdb" align="center" width="15%"><font size=-2>Ref. Phys.</th>
						<th bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>Rm #</th>
						<th bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>HD</th>
						<th bgcolor="#dbdbdb" align="center" width="3%"><font size=-2>POD</th>
						<th bgcolor="#dbdbdb" align="center" width="10%"><font size=-2>Immuno</th>
						<th bgcolor="#dbdbdb" align="center" width="12%"><font size=-2>Meds</th>
						<th bgcolor="#dbdbdb" align="center" width="15%"><font size=-2>Diagnoses & Procedures</th>
						<th bgcolor="#dbdbdb" align="center" width="15%"><font size=-2>Notes & Plans</th>
						<%Do While not objRS.EOF
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qPhysicians Where PatientID =" & objRS("PatientID") &" "
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, oConn,1 , 3

					Set objRSTx = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select TxDate from Transplants Where PatientID =" & objRS("PatientID") &" order by TxDate desc "
					'Open the recordset getting the patient details
					objRSTx.Open strSQL, oConn,1 , 3

					Set objRSIm = Server.CreateObject("ADODB.Recordset")
					objRSIm.Open "Select Immuno From Immunosup Where PatientID="&objRS("PatientID")&" and StopDate is Null" , oConn, 1, 3

					Set objRSMed = Server.CreateObject("ADODB.Recordset")
					objRSMed.Open "Select Medication From Medication Where PatientID="&objRS("PatientID")&" and StopDate is Null" , oConn, 1, 3%>

						<TR><%If objRS("Reason")="Pre-transplant complication" Then
							 iReason=1
							ElseIf objRS("Reason")="Transplant" Then
							iReason=2
							ElseIf objRS("Reason")="Post-transplant complication" Then
							iReason=3
							ElseIf objRS("Reason")="Donor" Then
							iReason=4
							Else
							iReason=5
							End If%>
						<TD align="center"><font size=-2><b>
								 <%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</TD>
						<TD align="center"><font size=-2><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=Round((Date()-objRS("DOB"))/365.25,0)%><%=objRS("Gender")%> &nbsp; </TD>
						<TD align="center" ><font size=-2><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "& objRS2("State")&" "&objRS2("Zip")%> &nbsp;</TD>
						<TD align="center"><font size=-2><%=objRS("RoomNum")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=Round(Date()-objRS("AdmitDate"),0)%> &nbsp; </TD>
						<TD align="center"><font size=-2><%If not objRSTx.EOF then Response.write Round(Date()-objRSTx("TxDate"),0)%> &nbsp; </TD>
						<TD align="center"><font size=-2><%Do While not objRSIm.EOF Response.write objRSIm("Immuno")&", "%>
						<%objRSIm.MoveNext
						Loop%> &nbsp; </TD>
						<TD align="center"><font size=-2><%Do While not objRSMed.EOF Response.write objRSMed("Medication")&", "%>
						<%objRSMed.MoveNext
						Loop%> &nbsp; </TD>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&objRS("PatientID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&Date()&"' order by ServiceDate" , oConn, 1, 3%>

							<TD align="center"><font size=-2> <%=objRS("Indication")&"."%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<%if not objRS3.EOF then response.write objRS3("CPT")&" "&objRS1("ServiceDate")&"."%>
							<%objRS3.Close
							Set objRS3 = Nothing
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<%if not objRS4bis.EOF then response.write objRS4bis("CPT")&" "&objRS1("ServiceDate")&". "%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<%if not objRS5.EOF then response.write objRS5("CPT")&" "&objRS1("ServiceDate")&". " %>
							<%objRS5.Close
							Set objRS5 = Nothing
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<%if not objRS6.EOF then response.write objRS6("CPT")&" "&objRS1("ServiceDate")&". "%>
							<%objRS6.Close
							Set objRS6 = Nothing
							End If

							If Len(objRS1("Other"))>0 Then%>
							<%=objRS1("Other")&" "&objRS1("ServiceDate")&". "%>
							<%End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&objRS("PatientID")&" and TxDate>='"&objRS("AdmitDate")&"' order by TxDate" , oConn, 1, 3%>


						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write objRS1("LiverType")&" Liver transplant "&objRS1("TxDate")&". "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write objRS1("KidneyType")&" Kidney transplant "&objRS1("TxDate")&". "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write objRS1("PancreasType")&" Pancreas transplant "&objRS1("TxDate")&". "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

							&nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Impression")&". "&objRS("Plan")%> &nbsp; </TD>
						</TR>
							<%objRS.MoveNext
						objRSIm.Close
					Set objRSIm = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRSMed.Close
					Set objRSMed = Nothing
					objRSTx.Close
					Set objRSTx = Nothing
						Loop%>
						</table>

					<%objRS.Close
					Set objRS = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
