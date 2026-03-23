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
					Dim objRS1
					Dim objRS2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim conn_tatyana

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
	objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where TxID=" &Request.Form("txtTxID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the TRR report of a Liver Recipient
' *******************************************************************************************************
		If Len(objRS4("LiverType")) Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSLTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>

						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 40%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Source of Payment Primary: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Primary:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr><td>Source of Payment Secondary:</td>
							<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Secondary:</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
					%>


						<%
						for iCounter=41 to 46%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						<tr><td>BMI:</td>
						<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%></td>
							</tr>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							

						<%do While not objRS1.EOF %>
						<tr><td>PreviousTxOrgan: </td>
						<td> <%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp; </td></tr>
						<tr><td>PreviousTxDate: </td>
						<td> <%=objRS1("TxDate")%>&nbsp; </td></tr>
						<tr><td>PreviousTxFailure: </td>
						<td> <%=objRS1("GfailureDate")%>&nbsp; </td></tr>
						<%objRS1.MoveNext
							Loop
							
						objRS1.Close
						Set objRS1 = Nothing%>	


						<%
						for iCounter=47 to 51%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
						<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")
					     Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("TxDate")&"')) order by LabDate desc",conn_tatyana ,1,3%>

						<tr><td >LabDate</td>
							<td ><%=objRS1("LabDate")%>&nbsp;</td>
						</tr>
						<tr><td >SGPT</td>
							<td ><%=objRS1("LabValue")%>&nbsp;</td>
						</tr>

						<%objRS1.Close
						Set objRS1 = Nothing
								
								
						for iCounter=52 to 92%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Liver graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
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
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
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
						
						<tr><td width="20%"><%=objRS.Fields(93).name%> :  </td>
							<td width="80%"><%=objRS.Fields(93).value %>&nbsp;</td>
						</tr>

				<%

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


					conn_tatyana.Close
					Set conn_tatyana = Nothing
%>


					<%
						for iCounter=94 to 95%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						for iCounter=96 to objRS.Fields.Count-9%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
' * Step2: Display the TRR report of a selected Kidney and Pancreas Recipient
' *******************************************************************************************************
		ElseIf Len(objRS4("KidneyType"))>0  and Len(objRS4("PancreasType"))>0 Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKPTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney-Pancreas Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<%
						for iCounter=1 to 38%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Source of Payment Primary: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Primary:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr><td>Source of Payment Secondary:</td>
							<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Secondary:</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
					%>


						<%
						for iCounter=39 to 44%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
						<tr><td>BMI:</td>
						<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%></td>
							</tr>
							
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							

						<%do While not objRS1.EOF %>
						<tr><td>PreviousTxOrgan: </td>
						<td> <%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp; </td></tr>
						<tr><td>PreviousTxDate: </td>
						<td> <%=objRS1("TxDate")%>&nbsp; </td></tr>
						<tr><td>PreviousTxFailure: </td>
						<td> <%=objRS1("GfailureDate")%>&nbsp; </td></tr>
						<%objRS1.MoveNext
							Loop
							
						objRS1.Close
						Set objRS1 = Nothing%>		
						
						<%
						for iCounter=45 to 49%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("TxDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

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
						for iCounter=50 to 79%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						<tr><td>PumpHrs :  </td>
							<td><%= objRS("PumpHr")%>&nbsp;</td>
						</tr>
						<tr><td>PumpMin :  </td>
							<td><%=objRS("PumpMin")%>&nbsp;</td>
						</tr>
						<tr><td>KAnastomoticTime :  </td>
							<td><%= objRS("KAnastomoticTime")%>&nbsp;</td>
						</tr>
						<tr><td>2nd Left KAnastomoticTime :  </td>
							<td><%=objRS("2ndLKAnastomoticTime")%>&nbsp;</td>
						</tr>
						<tr><td>PAnastomoticTime :  </td>
							<td><%=objRS("PAnastomoticTime")%>&nbsp;</td>
						</tr>
						
						<%
						for iCounter=80 to 83%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
						<%If objRS("PVenousManagt")="Right external iliacs" or objRS("PVenousManagt")="Left external iliacs" or objRS("PVenousManagt")="Right common iliac" or objRS("PVenousManagt")="Left common iliac" or objRS("PVenousManagt")="IVC" then%>
						<tr><td>VenousVascMgt : </td>
								<td>Systemic system (iliac:cava)</td></tr>
						<%Else%>
						<tr><td>VenousVascMgt : </td>
								<td><%=objRS("PVenousManagt") %></td></tr>
						<%end If%>

						<%
						for iCounter=85 to 101%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Resumed maintenance dialysis  :</td>
							<td>No</td></tr>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

						<tr><td>Resumed maintenance dialysis  : </td>
							<td>Yes</td></tr>
						<tr><td>Date resumed  : </td>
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

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>DateGraftFailure : </td>
							<td>&nbsp;</td></tr>
						<%Else%><tr><td>DateGraftFailure  : </td>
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
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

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
						for iCounter=102 to 112%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


				<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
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

					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>DateGraftFailure : </td>
							<td>&nbsp;</td></tr>
						<%Else%>

						<tr><td>DateGraftFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>
						<%end If%>
						<%
						for iCounter=113 to 114%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure : </td>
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
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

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
						for iCounter=115 to 116%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=0 and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Pancreatitis :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Pancreatitis :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Anastomosis%' and LeadsToLoss=0 and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Anastomotic leak :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Anastomotic leak :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type='Abscess' or Type='Infection of Pancreas') and LeadsToLoss=0 and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Abscess  or local infection:</td><td> No</td></tr>
						<%Else%>
						<tr><td>Abscess  or local infection :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
					<%
						for iCounter=117 to 119%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						for iCounter=120 to objRS.Fields.Count-20%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
' * Step3: Display the TRR report of a selected Kidney Recipient
' *******************************************************************************************************
		ElseIf Len(objRS4("KidneyType"))  Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 35%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Source of Payment Primary: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Primary:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr><td>Source of Payment Secondary:</td>
							<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Secondary:</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
					%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							

						<%do While not objRS1.EOF %>
						<tr><td>PreviousTxOrgan: </td>
						<td> <%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp; </td></tr>
						<tr><td>PreviousTxDate: </td>
						<td> <%=objRS1("TxDate")%>&nbsp; </td></tr>
						<tr><td>PreviousTxFailure: </td>
						<td> <%=objRS1("GfailureDate")%>&nbsp; </td></tr>
						<%objRS1.MoveNext
							Loop
							
						objRS1.Close
						Set objRS1 = Nothing%>	
						
						<%
						for iCounter=36 to 38%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("TxDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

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
						for iCounter=39 to 59%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						<tr><td >PumpHrs :  </td>
							<td ><%=objRS("PumpHr")%>&nbsp;</td>
						</tr>
						<tr><td >PumpMin :  </td>
							<td ><%=objRS("PumpMin")%>&nbsp;</td>
						</tr>
						<tr><td >AnastomoticTime :  </td>
							<td ><%=objRS("KAnastomoticTime")%>&nbsp;</td>
						</tr>
						<tr><td >2nd Left K AnastomoticTime :  </td>
							<td ><%=objRS("2ndLKAnastomoticTime")%>&nbsp;</td>
						</tr>
						<%
						for iCounter=60 to 85%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

			
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Resumed maintenance dialysis  :</td>
							<td>No</td></tr>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

						<tr><td>Resumed maintenance dialysis  : </td>
							<td>Yes</td></tr>
						<tr><td>Date resumed  : </td>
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

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure : </td>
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
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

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
						for iCounter=86 to 87%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

				<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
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

					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					<%
						for iCounter=88 to 94%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						for iCounter=95 to objRS.Fields.Count-18%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
' * Step4: Display the TRR report of a selected Pancreas Recipient
' *******************************************************************************************************
			ELseIf Len(objRS4("PancreasType"))>0 Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 36%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Source of Payment Primary: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Primary:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr><td>Source of Payment Secondary:</td>
							<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Source of Payment Secondary:</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
					%>


						<%
						for iCounter=37 to 42%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
						<tr><td>BMI:</td>
						<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%></td>
							</tr>
							
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							

						<%do While not objRS1.EOF %>
						<tr><td>PreviousTxOrgan: </td>
						<td> <%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp; </td></tr>
						<tr><td>PreviousTxDate: </td>
						<td> <%=objRS1("TxDate")%>&nbsp; </td></tr>
						<tr><td>PreviousTxFailure: </td>
						<td> <%=objRS1("GfailureDate")%>&nbsp; </td></tr>
						<%objRS1.MoveNext
							Loop
							
						objRS1.Close
						Set objRS1 = Nothing%>	
						
						<%
						for iCounter=43 to 47%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>	

					<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("TxDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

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
						for iCounter=48 to 73%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
						<tr><td >PAnastomoticTime:  </td>
							<td ><%=objRS("PAnastomoticTime")%>&nbsp;</td>
						</tr>
						
						<%
						for iCounter=74 to 78%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
						<%If objRS("PVenousManagt")="Right external iliacs" or objRS("PVenousManagt")="Left external iliacs" or objRS("PVenousManagt")="Right common iliac" or objRS("PVenousManagt")="Left common iliac" or objRS("PVenousManagt")="IVC" then%>
						<tr><td>VenousVascMgt : </td>
								<td>Systemic system (iliac:cava)</td></tr>
						<%Else%>
						<tr><td>VenousVascMgt : </td>
								<td><%=objRS("PVenousManagt") %></td></tr>
						<%end If%>
						<%

						for iCounter=80 to 92%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure : </td>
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
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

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


					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=0 and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Pancreatitis :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Pancreatitis :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Anastomosis%' and LeadsToLoss=0 and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Anastomotic leak :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Anastomotic leak :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type='Abscess' or Type='Infection of Pancreas') and LeadsToLoss=0 and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Abscess  or local infection:</td><td> No</td></tr>
						<%Else%>
						<tr><td>Abscess  or local infection :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>



					<%
						for iCounter=93 to 96%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						for iCounter=97 to objRS.Fields.Count-16%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS("DischargeDate")&"')" , oConn, 1, 3%>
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
