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
					Dim objRS1
					Dim objCmd1
					Dim objParm1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim conn_tatyana
					Dim objRS4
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
	objRS4.Open "Select  ReferralID, Organ  from Workup where ReferralID=" &Request.Form("txtRefID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the TCR report of a Liver Recipient
' *******************************************************************************************************
		If objRS4("Organ")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSLTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
					<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<%
						for iCounter=1 to 28%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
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
						<tr><td ><%=objRS.Fields(29).name%> :  </td>
							<td ><%=objRS.Fields(29).value %>&nbsp;</td>
						</tr>
						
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
						for iCounter=30 to 54%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>

						<%End If
						objRS1.Close
					Set objRS1 = Nothing
					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					<%
						for iCounter=55 to objRS.Fields.Count-7%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

				</table>
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the TCR report of a selected Kidney Recipient
' *******************************************************************************************************
		ElseIf objRS4("Organ")="Kidney" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<%
						for iCounter=1 to 24%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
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
						
						<tr><td ><%=objRS.Fields(25).name%> :  </td>
							<td ><%=objRS.Fields(25).value %>&nbsp;</td>
						</tr>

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
						Set objRS1 = Nothing%>
				<%
						for iCounter=26 to 47%>
						<tr><td><%=objRS.Fields(iCounter).name%> :  </td>
							<td ><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>

						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Alb : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
							<tr><td>Serum Alb : </td>
								<td><%=objRS1("LabValue") %></td></tr>

						<%End If
						objRS1.Close
					Set objRS1 = Nothing
					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					<%
						for iCounter=48 to objRS.Fields.Count-5%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


				</table>
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step3: Display the TCR report of a selected Pancreas Recipient
' *******************************************************************************************************
				ElseIf objRS4("Organ")="Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<%
						for iCounter=1 to 24%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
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
						
						<tr><td ><%=objRS.Fields(25).name%> :  </td>
							<td ><%=objRS.Fields(25).value %>&nbsp;</td>
						</tr>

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
						for iCounter=26 to 47%>
						<tr><td><%=objRS.Fields(iCounter).name%> :  </td>
							<td ><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>

						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Alb : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
							<tr><td>Serum Alb : </td>
								<td><%=objRS1("LabValue") %></td></tr>

						<%End If
						objRS1.Close
					Set objRS1 = Nothing
					conn_tatyana.Close
					Set conn_tatyana = Nothing

						for iCounter= 48 to objRS.Fields.Count-5%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


				</table>
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step3: Display the TCR report of a selected Kidney and Pancreas Recipient
' *******************************************************************************************************
				ElseIf objRS4("Organ")="Kidney&Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKPTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney/Pancreas Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<%
						for iCounter=1 to 24%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
						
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
						
						<tr><td ><%=objRS.Fields(25).name%> :  </td>
							<td ><%=objRS.Fields(25).value %>&nbsp;</td>
						</tr>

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
						for iCounter=26 to 47%>
						<tr><td><%=objRS.Fields(iCounter).name%> :  </td>
							<td ><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>

						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Alb : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
							<tr><td>Serum Alb : </td>
								<td><%=objRS1("LabValue") %></td></tr>

						<%End If
						objRS1.Close
					Set objRS1 = Nothing
					conn_tatyana.Close
					Set conn_tatyana = Nothing

						for iCounter= 48 to objRS.Fields.Count-5%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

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

