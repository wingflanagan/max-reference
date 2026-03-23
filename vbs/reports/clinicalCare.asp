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


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRS4
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim UserRS
					Dim FullAccess

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					'Verify user access rights
					Set UserRS = Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					%>
			<tr>
				<td valign="top" width="597">
				<%
' *******************************************************************************************************
' * Step1: Display clinical CAre reports
' *******************************************************************************************************

			If objRS2("PatientType")="Hepatology" Then	%>
			<font face="Arial Black">Referral Information Report</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><form target="report" action="referralNoteHep.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%> ID="Hidden1">
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Referral data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
					</table>

			<%ElseIf objRS2("PatientType")="Nephrology" Then	%>
			<font face="Arial Black">Referral Information Report</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><form target="report" action="referralNoteNeph.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%> ID="Hidden2">
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Referral data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
					</table>

			<%Else%>
					<font face="Arial Black">Referral Note</font>
					<%If not objRS2("PatientType")="Donor" Then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="referralNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Referral data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
					<%else%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="donorReferralNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Referral data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
					<%End If%>

					<%If objRS2("PatientType")="Donor" Then%>
					<hr><font face="Arial Black">Kidney Donor Data for Review</font>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="donorReview.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Referral data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							Recipient:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from qPotentialRecipient where DonorPatientID=" &Request.QueryString("ID")&" ", Oconn, 1, 3
								%>
							<select name=txtRecipientID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("PatientID")%>" >
							<%=objRS4("FirstName")&" "&objRS4("LastName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
					<%Else%>
					<hr><font face="Arial Black">Activation Sheet</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="../pre-tx/activeSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Referral data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select ReferralDate, ReferralID, Organ from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate", Oconn, 1, 3
								%>
							<select name=txtRefID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("ReferralID")%>" >
							<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
					<%End If%>
					<hr><font face="Arial Black">Transplant Operative Note</font>
					<%If objRS2("PatientType")="Tx Patient" Then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="OpNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>

							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Transplant data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, LiverType, KidneyType, PancreasType  from Transplants where PatientID=" &Request.QueryString("ID")&"  ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")%>
							for <%If Len(objRS4("LiverType"))>0 then response.write"Liver"%>
							<%If Len(objRS4("KidneyType"))>0 then response.write" Kidney"%>
							<%If Len(objRS4("PancreasType"))>0 then response.write" Pancreas"%>
							</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>

					</table>

				<%End If%>

					<hr><font face="Arial Black">KP or L Transplant Record</font>
					<%If objRS2("PatientType")="Tx Patient" Then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="KPTxRecord.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>

							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Transplant data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, LiverType, KidneyType, PancreasType  from Transplants where PatientID=" &Request.QueryString("ID")&"  ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")%>
							for <%If Len(objRS4("LiverType"))>0 then response.write"Liver"%>
							<%If Len(objRS4("KidneyType"))>0 then response.write" Kidney"%>
							<%If Len(objRS4("PancreasType"))>0 then response.write" Pancreas"%>
							</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>

					</table>

				<%End If%>
					<hr><font face="Arial Black">Rounding Note as of today</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="../inPatient/roundingNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Admit data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select AdmitDate, InPatientID, Program, Reason, DischargeDate from InPatients where PatientID=" &Request.QueryString("ID")&" and IsNull(DischargeDate,0)=0 ORDER BY AdmitDate", Oconn, 1, 3
								%>
							<select name=txtIPID>
							<option></option>
							<%
							'Loop through the recordset adding each date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("InPatientID")%>" >
							<%=objRS4("AdmitDate")&" for "&objRS4("Reason")%>
							</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td align="center">
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
					<hr><font face="Arial Black">Discharge Note</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="DischargeNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Discharge data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select DischargeDate, InPatientID, Program, Reason from InPatients where PatientID=" &Request.QueryString("ID")&" and DischargeDate is not null ORDER BY DischargeDate", Oconn, 1, 3
								%>
							<select name=txtIPID>
							<option></option>
							<%
							'Loop through the recordset adding each date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("InPatientID")%>" >
							<%=objRS4("DischargeDate")&" for "&objRS4("Reason")%>
							</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
					<hr><font face="Arial Black">Follow-up Clinic Note</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="../follow-up/clinicNote.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Follow-up data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select VisitDate, VisitID, Program from FUVisits where PatientID=" &Request.QueryString("ID")&" ORDER BY VisitDate", Oconn, 1, 3
								%>
							<select name=txtVisitID>
							<option></option>
							<%
							'Loop through the recordset adding each date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("VisitID")%>" >
							<%=objRS4("VisitDate")&" with "&objRS4("Program")&" team"%>
							</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
					<hr>
			<table border=0 cellpadding="0" cellspacing="0" width="600">
						<tr><form target="report" action="listTestingMerge.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Pre OLT Testing Merge Data</font></td>
							<td>
							<%If FullAccess then%>
							  <input type=submit name=btnSubmit value="View">
							<%end If%>
							</td>
							</form>
						</tr>
					</table>
		<%End IF

					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

