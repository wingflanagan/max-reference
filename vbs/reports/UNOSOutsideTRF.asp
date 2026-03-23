<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim objRS4
					Dim objRS1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  VisitDate, VisitID, Program from FUVisits where VisitID=" &Request.Form("txtVisitID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the TRF report of a Liver Recipient
' *******************************************************************************************************
		If objRS4("Program")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSOutsideLTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><%=objRS1("Type")%> Protocol : <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate, InICU From InPatients Where PatientID="&Request.QueryString("ID")&" and  AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Hospitalization  : No</tr>
						<%Else%>
						<tr>Hospitalization  : Yes</tr>
						<%Do while Not objRS1.EOF%>
						<tr>Hospitalized on : <%=objRS1("AdmitDate")%></tr>
						<tr>In ICU : <%=objRS1("InICU")%></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Liver graft loss' and Category='Liver' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>PrimaryCauseGraftFailure  : <font color=Red>Missing</font></tr>
						<%Else%>
						<tr>PrimaryCauseGraftFailure  : <%=objRS1("Treatment")%></tr>
						<tr>Specify  : <%=objRS1("OtherTreatment")%></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate<='"&objRS4("VisitDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>ContributoryCauses  : <font color=Red>Missing</font></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr>ContributoryCauses  : <%=objRS1("Type")%></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Rejection%' and Category='Liver' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Patient treated for rejection  : No</tr>
						<%Else%>
						<tr>Patient treated for rejection  : Yes</tr>
						<%Do while Not objRS1.EOF%>
						<tr>Rejection on : <%=objRS1("EventDate")%></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<tr>Lab Data at Discharge</tr>

						<tr>TotalBilirubin : <font color=Red>Missing</font></tr>
							<tr>AST : <font color=Red>Missing</font></tr>
							<tr>ALT : <font color=Red>Missing</font></tr>
							<tr>AlkalinePhosphate : <font color=Red>Missing</font></tr>
							<tr>Albumin : <font color=Red>Missing</font></tr>
							<tr>Cr : <font color=Red>Missing</font></tr>

						<tr><br>Most Recent Lab Data</tr>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=22 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>TotalBilirubin : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>TotalBilirubin : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=23 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>AST : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>AST : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=24 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>ALT : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>ALT : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=25 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>AlkalinePhosphate : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>AlkalinePhosphate : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=27 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Albumin : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Albumin : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=7 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Cr : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Cr : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If

					'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

				</table>
				<%End If

				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the TRF report of a selected Kidney/Pancreas Recipient
' *******************************************************************************************************
		ElseIf objRS4("Program")="Kidney/Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSOutsideKPTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney/Pancreas Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><%=objRS1("Type")%> Protocol : <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate, InICU From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Hospitalization  : No</tr>
						<%Else%>
						<tr>Hospitalization  : Yes</tr>
						<%Do while Not objRS1.EOF%>
						<tr>Hospitalized on : <%=objRS1("AdmitDate")%></tr>
						<tr>In ICU : <%=objRS1("InICU")%></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and Category='Kidney' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Resumed maintenance dialysis  : No</tr>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

						<tr>Resumed maintenance dialysis  : Yes</tr>
						<tr>Date resumed  : <%=objRS1("EventDate")%></tr>
						<tr>DialysisCenter  : <%=objRS2("Center")%></tr>
						<tr>ESRDNetwork  : <%=objRS2("ESRDNetwork")%></tr>
						<tr>Provider#  : <%=objRS2("Provider#")%></tr>
						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and Category='Kidney' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>PrimaryCauseKGraftFailure  : <font color=Red>Missing</font></tr>
						<%Else%>
						<tr>PrimaryCauseKGraftFailure  : <%=objRS1("Treatment")%></tr>
						<tr>Specify  : <%=objRS1("OtherTreatment")%></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>ContributoryCauses  : <font color=Red>Missing</font></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr>ContributoryCauses  : <%=objRS1("Type")%></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and Category='Pancreas' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>PrimaryCausePGraftFailure  : <font color=Red>Missing</font></tr>
						<%Else%>
						<tr>PrimaryCausePGraftFailure  : <%=objRS1("Treatment")%></tr>
						<tr>Specify  : <%=objRS1("OtherTreatment")%></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>



						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Rejection%' and Category='Kidney' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Patient treated for K rejection  : No</tr>
						<%Else%>
						<tr>Patient treated for K rejection  : Yes</tr>
						<%Do while Not objRS1.EOF%>
						<tr>Rejection on : <%=objRS1("EventDate")%></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Rejection%' and Category='Pancreas' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Patient treated for P rejection  : No</tr>
						<%Else%>
						<tr>Patient treated for P rejection  : Yes</tr>
						<%Do while Not objRS1.EOF%>
						<tr>Rejection on : <%=objRS1("EventDate")%></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<tr><br>Most Recent Lab Data</tr>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=7 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Cr : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Cr : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
							objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=8 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Amylase : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Amylase : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=14 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Anionic Trypsinogen : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Anionic Trypsinogen : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS4("VisitDate")&"' and LabNum=9 order by LabDate desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Urinary Amylase : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Urinary Amylase : <%=objRS1("LabValue") %></tr>
							<tr>LabDate : <%=objRS1("LabDate") %></tr>
						<%End If
						objRS1.Close
						Set objRS1 = Nothing%>
						<tr>Glycosylated Hemoglobin : <font color=Red>Missing</font></tr>

					<tr>Pancreas Tx Complications</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=0 and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Pancreatitis : No</tr>
						<%Else%>
						<tr>Pancreatitis : Yes</tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Anastomosis%' and LeadsToLoss=0 and Category='Pancreas' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Anastomotic leak : No</tr>
						<%Else%>
						<tr>Anastomotic leak : Yes</tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type='Abscess' or Type='Infection of Pancreas') and LeadsToLoss=0 and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr>Abscess  or local infection: No</tr>
						<%Else%>
						<tr>Abscess  or local infection : Yes</tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


				</table>
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Note NO ISLET CELLS INFO SHOWN YET
' *******************************************************************************************************

		End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
