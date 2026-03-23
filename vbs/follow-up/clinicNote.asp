<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>Max: Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body onUnload=(radiology.close()&pathology.close())&(cardiology.close()&transcripts.close()) bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objParmbis
					Dim objRS1max
					Dim iDate
					Dim jDate
					Dim objCmd
					Dim objRSbis
					Dim objCmdbis
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the Clinic Note of Follow-up Data
' *******************************************************************************************************

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportClinicNote"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "VPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					If Len(Request.QueryString("VID"))>0 Then
					objParm.Value = Request.QueryString("VID")
					Else
					objParm.Value = Request.Form("txtVisitID")
					End If
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					Set objCmdbis = Server.CreateObject("ADODB.command")
					Set objParmbis = Server.CreateObject("ADODB.Parameter")
					Set objRSbis = Server.CreateObject("ADODB.recordset")

					Set objCmdbis.ActiveConnection = oConn
					objCmdbis.CommandText = "qProviders"
					objCmdbis.CommandType = adCmdStoredProc

					objParmbis.Name = "ID"
					objParmbis.Type = adInteger
					objParmbis.Direction = adParamInput
					objParmbis.Value = Request.QueryString("ID")

					objCmdbis.Parameters.Append objParmbis

					Set objRSbis = objCmdbis.Execute
					%>

						<p><font face="Arial Black" color="#191995" >Transplant Clinic Note</font>
						<br><font face="Arial Black" color="#191995" >Following Clinic at <%=objRS("Center")&" "&objRS("OtherCenter")%> on <%=objRS("VisitDate")%></font>
						<hr color="#191995">
						<p><font face="Arial Black">Patient Information</font>
							<br>Name: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("PatientAge")%> years,
											Sex: <%=objRS("Gender")%>
							<br>Organ(s) Transplanted:
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and TxDate<'"&objRS("VisitDate")&"' order by TxDate " , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"

							End If%>

							<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("KidneyType"))>0 Then
							Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("KidneyType")&" kidney transplant, "&DateDiff("ww", objRS1("TxDate"), Date)&" weeks post-transplant"

							End If%>
							<%If Len(objRS1("PancreasType"))>0 Then
							Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("PancreasType")&" pancreas transplant, "&DateDiff("ww", objRS1("TxDate"), Date)&" weeks post-transplant"

							End If%>
							<%If Len(objRS1("LiverType"))>0 Then
							Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("LiverType")&" liver transplant, "&DateDiff("ww", objRS1("TxDate"), Date)&" weeks post-transplant"

							End If%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<br>Latest Hospitalization:
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate<'"&objRS("VisitDate")&"' order by AdmitDate Desc" , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							None
							<%Else%>
							<%Response.Write"<br>from: "&objRS1("AdmitDate")%>
							<%If Len(objRS1("DischargeDate"))>0 Then Response.Write", to: "&objRS1("DischargeDate") Else Response.Write" and still in hospital"%>
							, for <%=objRS1("Reason")%> reason
							<%End If
							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<br><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
							response.write"None"

						Else%>

						<%Do While Not objRS1.EOF%>
						start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")&","%>

						<%objRS1.MoveNext

						Loop

						End If
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
						%>
						<br><font face="Arial Black">Complaints/Problems</font>
						<br><%=objRS("Complaints")%>

						<br><font face="Arial Black">Vital Signs</font>
						<br>Temperature: <%=objRS("Temperature")%>F, Blood pressure:<%=objRS("BPSystolic")%>/<%=objRS("BPDiastolic")%>
						,Heart rate:<%=objRS("HeartRate")%>BPM, Weight:<%=objRS("lbsWeight")%>lbs.
								<%If objRS("kgWeight")>0 Then response.write" or "& Round(objRS("kgWeight"),1)&"kg." Else Response.Write "&nbsp;"%>

						<br><font face="Arial Black">Physical Exam</font>
						<br><%=objRS("Physical")%>

						<br><font face="Arial Black">Latest Laboratory</font>
						<%
						Dim FSO
						Dim conn_mind
						Dim MindRS

						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set MindRS = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA', 'TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc")


						Set objRS1max = Server.CreateObject("ADODB.Recordset")
							objRS1max.Open "Select LabDate From qLabValues Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
						If not objRS1max.EOF then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate='"&objRS1max("LabDate")&"'  " , oConn, 1, 3%>

						<%If objRS1.EOF and MindRS.EOF then
						response.write"None"



						Else
							If MindRS.EOF then%>
								<%iDate = objRS1("LabDate")%>
								on <%=objRS1("LabDate")%>:
								<%jDate = objRS1("LabDate")
								Do While jDate = iDate %>
								<%=objRS1("LabType")&":"&objRS1("LabValue")&"; "%>


								<%objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
								Loop


							else
								If objRS1("LabDate")>MindRS("LabDate") then%>
									<%iDate = objRS1("LabDate")%>
									on <%=objRS1("LabDate")%>:
									<%jDate = objRS1("LabDate")
									Do While jDate = iDate %>
									<%=objRS1("LabType")&":"&objRS1("LabValue")&"; "%>


									<%objRS1.MoveNext
									If not objRS1.EOF Then
									jDate = objRS1("LabDate")
									Else
									jDate = 0
									End If
									Loop

								Else
									iDate = MindRS("LabDate")%>
									on <%=MindRS("LabDate")%>:
									<%jDate = MindRS("LabDate")
									Do While jDate = iDate %>
									<%=MindRS("code")&":"&MindRS("LabValue")&"; "%>


									<%MindRS.MoveNext
									If not MindRS.EOF Then
									jDate = MindRS("LabDate")
									Else
									jDate = 0
									End If
									Loop

								End If
							End If
						end If


					objRS1.Close
					Set objRS1 = Nothing
					Elseif not MindRS.EOF then
						iDate = MindRS("LabDate")%>
							on <%=MindRS("LabDate")%>:
							<%jDate = MindRS("LabDate")
							Do While jDate = iDate %>
							<%=MindRS("code")&":"&MindRS("LabValue")&"; "%>


							<%MindRS.MoveNext
							If not MindRS.EOF Then
							jDate = MindRS("LabDate")
							Else
							jDate = 0
							End If
							Loop
					End If
					MindRS.Close
					Set MindRS = Nothing
					objRS1max.Close
					Set objRS1max = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing
					%>

					<br><font face="Arial Black">Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"See pharmacy reconciliation list"

							Else%>

						<%Do While Not objRS1.EOF%>
						on <%=objRS1("Medication")&" at dose: "&objRS1("Dose")&" "&objRS1("Comment")&", "%>

						<%objRS1.MoveNext

						Loop

							End If
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><font face="Arial Black">Immunosuppressive Therapy</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
							response.write"None"

						Else%>

						<%Do While Not objRS1.EOF%>
						start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&", "%>
						<%objRS1.MoveNext

						Loop

						End If
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><font face="Arial Black">Impression</font>
						<br><%=objRS("Impression")%>
						<br><font face="Arial Black">Plan</font>
						<br><%=objRS("Plan")%>

						<br><font face="Arial Black">Time</font>
						<br>I spent <%=objRS("PatientTime")%> minutes with this patient.
						<br>Counseling/coordination of care issues where: <%=objRS("TimeSpentFor")%>


						<br><font face="Arial Black">Referring Physicians</font>
						<%Do While Not objRSbis.EOF
						If objRSbis("Inactive")="False" Then%>
						<br><%=objRSbis("FName")&" "&objRSbis("LName")&", "&objRSbis("Prefixe")&", "%>
						<%=objRSbis("Address1")&" "&objRSbis("Address2")&", "&objRSbis("City")&", "&objRSbis("State")&" "&objRSbis("Zip")%> Phone: <%=objRSbis("Phone")%> Fax: <%=objRSbis("Fax")%>

						<%	End If
						objRSbis.MoveNext
						Loop%>
						<br><font face="Arial Black">Attendings signature</font>
						<br><%=objRS("FName")&" "&objRS("LName")%>
						<br>Today's Date/Time: <%=Date&" "&Time%>
						</p>


						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>










				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					objRSbis.Close
					Set objRSbis = Nothing
					Set objParmbis = Nothing
					Set objCmdbis = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
