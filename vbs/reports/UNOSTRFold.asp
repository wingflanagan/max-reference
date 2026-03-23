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
					Dim objRS4
					Dim objRS5
					Dim objRS1
					Dim objRS2
					Dim objCmd3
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
					Dim conn_tatyana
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
					objCmd3.CommandText = "UNOSLTRF"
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
						for iCounter=1 to 25%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Hospitalization  :</td>
							<td> No</td></tr>
						<%Else%>
						<tr><td>Hospitalization  :</td>
							<td> Yes</td></tr>
						<tr><td>Number of Hosp:</td>
							<td><%=objRS1.RecordCount%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%
						for iCounter=26 to 30%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Primary Insurance: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Primary Insurance:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=31 to 41%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>




						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Liver graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>
						<%Else%>
						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	%>

				<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>TotalBilirubin : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>TotalBilirubin : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>SGT/ALT : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>SGT/ALT : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Alb : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Alb : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing


						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>INR : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>INR : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>TotalBilirubin : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>TotalBilirubin : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>SGT/ALT : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>SGT/ALT : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Alb : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Alb : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing


						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>INR : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>INR : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing


					conn_tatyana.Close
					Set conn_tatyana = Nothing
%>


					<%
						for iCounter=42 to 95%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

					<%
						for iCounter=96 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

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
' * Step2: Display the TRF report of a selected Kidney/Pancreas Recipient
' *******************************************************************************************************
		ElseIf objRS4("Program")="Kidney/Pancreas" Then

				Set objRS5 =  Server.CreateObject("ADODB.Recordset")
				objRS5.Open "Select TxDate, TxID, KidneyType, PancreasType from Transplants where TxID=" &Request.Form("txtTxID")&" ", Oconn, 1, 3

			If Len(objRS5("KidneyType")) and Len(objRS5("PancreasType")) Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKPTRF"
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
						for iCounter=1 to 28%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Hospitalization  :</td>
							<td> No</td></tr>
						<%Else%>
						<tr><td>Hospitalization  :</td>
							<td> Yes</td></tr>
						<tr><td>Number of Hosp:</td>
							<td><%=objRS1.RecordCount%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%
						for iCounter=29 to 33%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Primary Insurance: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Primary Insurance:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=34 to 42%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>

						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	%>

				<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing%>


					<%
						for iCounter=43 to 43%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate<='"&objRS4("VisitDate")&"' order by EventDate desc" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Date Resumed maintenance dialysis  :</td>
							<td></td></tr>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

						<tr><td>Date maintenance dialysis resumed  : </td>
							<td><%=objRS1("EventDate")%></td></tr>
						<tr><td>Provider#  : </td>
							<td><%=objRS2("Provider#")%></td></tr>
						<tr><td>DialysisCenter  : </td>
							<td><%=objRS2("Center")%></td></tr>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

					<%
						for iCounter=44 to 49%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>


						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=50 to 51%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	%>

					<%
						for iCounter=52 to 53%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('AYT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Amylase : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Amylase : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Pancreatitis :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Pancreatitis :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Anastomosis%' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Anastomotic leak :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Anastomotic leak :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type='Abscess' or Type='Infection of Pancreas') and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Abscess  or local infection:</td><td> No</td></tr>
						<%Else%>
						<tr><td>Abscess  or local infection :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=54 to 95%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>


					<%
						for iCounter=96 to 97%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='BK (Polyoma) Virus' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>BK Virus Treatment:</td><td> No</td></tr>
						<%Else%>
						<tr><td>BK Virus Treatment :</td><td> Yes</td></tr>
						<tr><td>Treatment :</td><td><%= objRS1("Treatment")%></td></tr>
						<tr><td>Other Treatment :</td><td> <%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=98 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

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
' * Step3: Display the TRF report of a selected Kidney Recipient
' *******************************************************************************************************
		ElseIf Len(objRS5("KidneyType")) Then
				Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
		<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 26%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Hospitalization  :</td>
							<td> No</td></tr>
						<%Else%>
						<tr><td>Hospitalization  :</td>
							<td> Yes</td></tr>
						<tr><td>Number of Hosp:</td>
							<td><%=objRS1.RecordCount%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%
						for iCounter=27 to 32%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Primary Insurance: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Primary Insurance:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=33 to 43%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>


						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing


						for iCounter=44 to 44%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate<='"&objRS4("VisitDate")&"' order by EventDate desc" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Date Resumed maintenance dialysis  :</td>
							<td></td></tr>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

						<tr><td>Date maintenance dialysis resumed  : </td>
							<td><%=objRS1("EventDate")%></td></tr>
						<tr><td>Provider#  : </td>
							<td><%=objRS2("Provider#")%></td></tr>
						<tr><td>DialysisCenter  : </td>
							<td><%=objRS2("Center")%></td></tr>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

					<%
						for iCounter=45 to 80%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>


					<%
						for iCounter=81 to 86%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='BK (Polyoma) Virus' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>BK Virus Treatment:</td><td> No</td></tr>
						<%Else%>
						<tr><td>BK Virus Treatment :</td><td> Yes</td></tr>
						<tr><td>Treatment :</td><td><%= objRS1("Treatment")%></td></tr>
						<tr><td>Other Treatment :</td><td> <%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=87 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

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
' * Step3: Display the TRR report of a selected Pancreas Recipient
' *******************************************************************************************************
		ElseIf Len(objRS5("PancreasType")) Then
				Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
		<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 25%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Hospitalization  :</td>
							<td> No</td></tr>
						<%Else%>
						<tr><td>Hospitalization  :</td>
							<td> Yes</td></tr>
						<tr><td>Number of Hosp:</td>
							<td><%=objRS1.RecordCount%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%
						for iCounter=26 to 30%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Primary Insurance: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Primary Insurance:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=31 to 40%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>

						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	%>

				<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")%>



							<%
						for iCounter=41 to 42%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>




					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('AYT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Amylase : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Amylase : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Pancreatitis :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Pancreatitis :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Anastomosis%' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Anastomotic leak :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Anastomotic leak :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type='Abscess' or Type='Infection of Pancreas') and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Abscess  or local infection:</td><td> No</td></tr>
						<%Else%>
						<tr><td>Abscess  or local infection :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=43 to 83%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>




					<%
						for iCounter=84 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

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



		End If
					objRS5.Close
					Set objRS5 = Nothing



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
