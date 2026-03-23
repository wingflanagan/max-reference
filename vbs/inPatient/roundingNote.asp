<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim objRS4bis
					Dim objRS5
					Dim objRS6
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
' * Step1: Display the Rounding note
' *******************************************************************************************************

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportRounding"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					If Len(Request.QueryString("IPID"))>0 Then
					objParm.Value = Request.QueryString("IPID")
					Else
					objParm.Value = Request.Form("txtIPID")
					End If
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute


					If Len(objRS("DischargeDate"))>0 then%>
			NO ROUNDING NOTE AVAILABLE, PATIENT ALREADY DISCHARGED ON <%=objRS("DischargeDate")%>
			<%Else%>
						<%LinesCount = 0%>

						<p><font face="Arial Black" color="#191995" >Transplant Hospitalization Progress Note : <%=objRS("Program")%> team</font>
						<hr color="#191995"></p>
						<p>	Date of admission for this hospitalization: <%=objRS("AdmitDate")%>,
							Number of days admitted: <%=DateDiff("d", objRS("AdmitDate"), Date)%> days

						<br><font face="Arial Black">Patient Information</font>
							<br>Name: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("PatientAge")%> years,
											Sex: <%=objRS("Gender")%>
							<br>Organ(s) Transplanted:
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate " , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							LinesCount = LinesCount+1
							End If%>
							<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("KidneyType"))>0 Then
							Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("KidneyType")&" kidney transplant, "&DateDiff("ww", objRS1("TxDate"), Date)&" weeks post-transplant"
							LinesCount = LinesCount+1
							ENd If%>
							<%If Len(objRS1("PancreasType"))>0 Then
							Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("PancreasType")&" pancreas transplant, "&DateDiff("ww", objRS1("TxDate"), Date)&" weeks post-transplant"
							LinesCount = LinesCount+1
							End If%>
							<%If Len(objRS1("LiverType"))>0 Then
							Response.Write"<br>on "&objRS1("TxDate")&": "&objRS1("LiverType")&" liver transplant, "&DateDiff("ww", objRS1("TxDate"), Date)&" weeks post-transplant"
							LinesCount = LinesCount+1
							ENd If%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<br>Latest Hospitalization:
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From InPatients Where PatientID="&Request.QueryString("ID")&" order by AdmitDate Desc" , oConn, 1, 3%>

							<%Response.Write"<br>admitted on: "&objRS1("AdmitDate")%>
							<%If Len(objRS1("DischargeDate"))>0 Then Response.Write", discharged on: "&objRS1("DischargeDate") Else Response.Write" and still in hospital"%>
							, for <%=objRS1("Reason")%> reason
							<%
							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						<br><font face="Arial Black">Complaints/Problems</font>
						<br><%=objRS("Complaints")%>


						<br><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null )  order by StartDate" , oConn, 1, 3%>
					<%If objRS1.EOF then
						response.write"None"

						Else %>

						<%Do While Not objRS1.EOF%>
						start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext

						Loop
						End If
							'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><font face="Arial Black">Clinical Events</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and EventDate>='"&objRS("AdmitDate")&"' order by EventDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"None"
						ENd If%>
						<%Do While Not objRS1.EOF%>
						on <%=objRS1("EventDate")&" for "&objRS1("Area")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")&", "%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")&", "%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss, "%>

						<%objRS1.MoveNext
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%If objRS("DeathDate")>=objRS("AdmitDate") Then Response.Write"<br>Patient died of "&objRS("CauseDeath")&": "&objRS("DeathSpec")%>

						<br><font face="Arial Black">Vital Signs</font>
						<br>Temperature: <%=objRS("Temperature")%>F, Blood pressure:<%=objRS("BPSystolic")%>/<%=objRS("BPDiastolic")&", "%>
						Heart rate:<%=objRS("HeartRate")%>BPM, Weight:<%=objRS("lbsWeight")%>lbs.
								<%If objRS("kgWeight")>0 Then response.write" or "& Round(objRS("kgWeight"),1)&"kg." Else Response.Write "&nbsp;"%>
						<br><font face="Arial Black">Physical Exam</font>
						<br><%=objRS("Physical")%>

						<p><font face="Arial Black">Other Procedures Performed (during this admission)</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate>='"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"None"
							End If%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							on <%=objRS1("ServiceDate")&" ("&Round(Date()-objRS1("ServiceDate"),0)&" post-op days): "& objRS3("CPT")&", "%>
							<%objRS3.Close
							Set objRS3 = Nothing
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")&", "%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							on <%=objRS1("ServiceDate")&": "& objRS5("CPT")&", "%>
							<%objRS5.Close
							Set objRS5 = Nothing
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							on <%=objRS1("ServiceDate")&": "& objRS6("CPT")&", "%>
							<%objRS6.Close
							Set objRS6 = Nothing
							End If

							If Len(objRS1("Other"))>0 Then%>
							on <%=objRS1("ServiceDate")&": "& objRS1("Other")&", "%>
							<%
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<br><font face="Arial Black">Latest Laboratory</font>
						<%
						Dim FSO
						Dim conn_mind
						Dim MindRS

						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA','TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc")


						'Set objRS1max = Server.CreateObject("ADODB.Recordset")
						'	objRS1max.Open "Select LabDate From qLabValues Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
						'If not objRS1max.EOF then
						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'	objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate='"&objRS1max("LabDate")&"'  " , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"None"
						%>


						<%Else %>
							<%iDate = objRS1("LabDate")%>
							on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While jDate = iDate %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%
						end If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing
					%>
					<br><font face="Arial Black">Cultures</font>
						<%

						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, vw_lab_result_mcode.mcode,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode ='CULT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by lab_batt.collect_dttm desc")


						If objRS1.EOF then
							response.write"None"
						Else%>


							<%iDate = objRS1("collect_dttm")%>
							on <%=objRS1("collect_dttm")%>:
							<%jDate = objRS1("collect_dttm")
							Do While jDate = iDate %>
							<%=objRS1("specimen_type")&":"&objRS1("lab_result_txt")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("collect_dttm")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%


						End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
						conn_mind.Close
						Set conn_mind = Nothing
						Set FSO = Nothing
						%>

						<br><font face="Arial Black">Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate='"&Date&"' or StartDate='"&Date&"') order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"None"
						End If%>
						<%Do While Not objRS1.EOF%>
						start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Route")&", "&objRS1("Comment")&", "%>

						<%objRS1.MoveNext
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><font face="Arial Black">Immunosuppressive Therapy</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null) order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"None"
						End If%>
						<%Do While Not objRS1.EOF%>
						start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&", "%>
						<%objRS1.MoveNext
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1max = Server.CreateObject("ADODB.Recordset")
							objRS1max.Open "Select LevelDate From qImmunoLevel Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
						If not objRS1max.EOF then

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qImmunoLevel Where PatientID="&Request.QueryString("ID")&" and LevelDate='"&objRS1max("LevelDate")&"'  " , oConn, 1, 3%>

						<%Do While not objRS1.EOF%>
							<%iDate = objRS1("LevelDate")%>
							<br>Blood level on <%=objRS1("LevelDate")%>:
							<%jDate = objRS1("LevelDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<% If Len(objRS1("CSA"))>0 then response.write"CSA Level: "&objRS1("CSA")&", "%>
							<% If Len(objRS1("Sirol"))>0 then response.write" Sirolimus Level: "&objRS1("Sirol")&", "%>
							<% If Len(objRS1("Tacro"))>0 then response.write" Tacrolimus Level: "&objRS1("Tacro")%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LevelDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%
						Loop
					objRS1.Close
					Set objRS1 = Nothing
					End If
					objRS1max.Close
					Set objRS1max = Nothing%>
						<br><font face="Arial Black">Impression</font>
						<br><%=objRS("Impression")%>
						<br><font face="Arial Black">Plan</font>
						<br><%=objRS("Plan")%>
						<br><font face="Arial Black">Attendings signature</font>
						<br>Today's Date/Time: <%=Date&" "&Time%>
						</p>
						<%'For addBlank=LinesCount to 6
							'response.write "<br>"
							'next%>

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

		<%End If%>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
