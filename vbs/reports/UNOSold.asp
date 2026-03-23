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
					Dim objRS4
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim Counter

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
					%>
			<tr>
				
				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>	<%

' *******************************************************************************************************
' * Step1: Display UNOS reports of a selected Recipient
' *******************************************************************************************************
			If objRS2("PatientType")="Tx Patient" Then	%>
					<font face="Arial Black">Activation Form</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="UNOSActivation.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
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
					<hr><font face="Arial Black">Transplant Candidate Registration Form</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="UNOSTCR.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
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
					<hr><font face="Arial Black">Transplant Recipient Registration Form</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="UNOSTRR.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Transplant data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType, ReferralID from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"Liver "%>
							<%If Len(objRS4("KidneyType")) then response.write"Kidney "%>
							<%If Len(objRS4("PancreasType")) then response.write "Pancreas "%>
							tx</option>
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
					<hr><font face="Arial Black">Transplant Recipient Follow-up Form</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="UNOSTRF.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td>Transplanted on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"Liver "%>
							<%If Len(objRS4("KidneyType")) then response.write"Kidney "%>
							<%If Len(objRS4("PancreasType")) then response.write "Pancreas "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							
							<td align="left"></td>
						</tr>
						<tr>
							
							<td >Follow-up data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select VisitDate, VisitID, Program from FUVisits where PatientID=" &Request.QueryString("ID")&" ORDER BY VisitDate", Oconn, 1, 3
								%>
							<select name=txtVisitID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("VisitID")%>" >
							<%=objRS4("VisitDate")&" with "&objRS4("Program")&" team"%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td>For <select name="txtFollowupCode" >
							<option value="6">6 month follow-up</option>
							<option value="10">1 year follow-up</option>
							<option value="20">2 year follow-up</option>
							<option value="30">3 year follow-up</option>
							<option value="40">4 year follow-up</option>
							<option value="50">5 year follow-up</option>
							<option value="60">6 year follow-up</option>
							<option value="70">7 year follow-up</option>
							<option value="80">8 year follow-up</option>
							<option value="90">9 year follow-up</option>
							<option value="100">10 year follow-up</option>
							<option value="110">11 year follow-up</option>
							<option value="120">12 year follow-up</option>
							<option value="130">13 year follow-up</option>
							<option value="140">14 year follow-up</option>
							<option value="150">15 year follow-up</option>
							<option value="160">16 year follow-up</option>
							<option value="170">17 year follow-up</option>
							<option value="180">18 year follow-up</option>
							<option value="190">19 year follow-up</option>
							<option value="200">20 year follow-up</option>
							<option value="210">21 year follow-up</option>
							<option value="220">22 year follow-up</option>
							<option value="230">23 year follow-up</option>
							<option value="240">24 year follow-up</option>
							<option value="250">25 year follow-up</option>
							<option value="260">26 year follow-up</option>
							<option value="270">27 year follow-up</option>
							<option value="280">28 year follow-up</option>
							<option value="290">29 year follow-up</option>
							<option value="300">30 year follow-up</option>
							<option value="310">31 year follow-up</option>
							<option value="320">32 year follow-up</option>
							<option value="330">33 year follow-up</option>
							<option value="340">34 year follow-up</option>
							<option value="350">35 year follow-up</option>
							<option value="360">36 year follow-up</option>
							<option value="370">37 year follow-up</option>
							<option value="380">38 year follow-up</option>
							<option value="390">39 year follow-up</option>
							<option value="400">40 year follow-up</option>
							<option value="410">41 year follow-up</option>
							<option value="420">42 year follow-up</option>
							<option value="430">43 year follow-up</option>
							<option value="440">44 year follow-up</option>
							<option value="450">45 year follow-up</option>
							<option value="460">46 year follow-up</option>
							<option value="470">47 year follow-up</option>
							<option value="480">48 year follow-up</option>
							<option value="490">49 year follow-up</option>
							<option value="500">50 year follow-up</option>
							<option value="510">51 year follow-up</option>
							<option value="520">52 year follow-up</option>
							<option value="530">53 year follow-up</option>
							<option value="540">54 year follow-up</option>
							<option value="550">55 year follow-up</option>
							<option value="560">56 year follow-up</option>
							<option value="570">57 year follow-up</option>
							<option value="580">58 year follow-up</option>
							<option value="590">59 year follow-up</option>
							<option value="800">Graft failure</option>
							<option value="801">1 year graft failure</option>
							<option value="802">2 year graft failure</option>
							<option value="998">Lost to follow up</option>
							<option value="999">Recipient Death</option>
							</select></td>

								<td align="left">
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>
		<%
' *******************************************************************************************************
' * Step2: Display UNOS reportd of a selected Donor
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then	%>
				<font face="Arial Black">Living Donor Registration Form</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="UNOSLDR.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Discharged on:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select DischargeDate, InPatientID, Reason, Program from InPatients where PatientID=" &Request.QueryString("ID")&" and Reason='Donor' and DischargeDate is not null ORDER BY DischargeDate", Oconn, 1, 3
								%>
							<select name=txtIPID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("InPatientID")%>" >
							<%=objRS4("DischargeDate")&" for Donation with "&objRS4("Program")&" Team"%></option>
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
					<hr><font face="Arial Black">Living Donor Follow-up Form</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="UNOSLDF.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Follow-up data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select VisitDate, VisitID, Program from FUVisits where PatientID=" &Request.QueryString("ID")&" ORDER BY VisitDate", Oconn, 1, 3
								%>
							<select name=txtVisitID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("VisitID")%>" >
							<%=objRS4("VisitDate")&" with "&objRS4("Program")&" team"%></option>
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
<%' *******************************************************************************************************
' * Step3: Display UNOS reportd of a selected Outside Tx just follow-up at UWMC
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Outside Tx" Then	%>
			<font face="Arial Black">Transplant Recipient Follow-up Form</font>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form target="report" action="UNOSOutsideTRF.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td >Patient: <%=objRS2("FirstName")&" "&objRS2("LastName")%></td>
							<td >Follow-up data from:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select VisitDate, VisitID, Program from FUVisits where PatientID=" &Request.QueryString("ID")&" ORDER BY VisitDate", Oconn, 1, 3
								%>
							<select name=txtVisitID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("VisitID")%>" >
							<%=objRS4("VisitDate")&" with "&objRS4("Program")&" team"%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select></td>
							<td align="left">
							<input type=submit name=btnSubmit value="View"></form></td>
						</tr>
					</table>

		<%End If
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

