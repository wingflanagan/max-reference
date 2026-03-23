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
					Dim objRS1
					Dim objRS4
					Dim strSQL5
					Dim objRS5
					Dim objRS3
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim strSQL3
					Dim objCmd1
					Dim oConn
					Dim oRSA
					Dim sqltextA
					Dim oRSB
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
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

	Dim RecordReferralID
	If Len(Request.QueryString("Referral"))>0 then
	RecordReferralID=Request.QueryString("Referral")
	Else
	RecordReferralID=Request.form("txtRefID")
	End IF	

	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	
	objRS4.Open "Select  Organ  from Workup where ReferralID=" &RecordReferralID&" ", Oconn, 1, 3
	


' *******************************************************************************************************
' * Step1: Display the activation sheet for lung recipient
' *******************************************************************************************************
		
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLungPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "RefID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					
					objParm.Value = RecordReferralID
					
					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					strSQL3 = "Select * from qLungWUWaitlist Where ReferralID =" &RecordReferralID&" and StopDate Is NULL order by StartDate desc"
					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open strSQL3, Oconn, 1, 3

					strSQL5 = "Select StartDate from qLungWUWaitlist Where ReferralID =" &RecordReferralID&"  order by StartDate asc"
					Set objRS5 = Server.CreateObject("ADODB.Recordset")
					objRS5.Open strSQL5, Oconn, 1, 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size=+1>UWMC Transplant Program</font></td>
						<td align="right"><p><font face="Arial Black" color="#191995" ><%=objRS("OrganSubType")&" "&objRS("Organ")%></font></td>
					</tr>
					<tr>
						<td><p><font face="Arial Black" color="#191995" >Activation Form</font></p></td>
						<td align="right"><p><font face="Arial Black" color="#191995" ><%=objRS("Status")%></font></p></td>
					</tr>
					</table>
						<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1 ><%=objRS("LastName")&", "& objRS("FirstName")%></font> </td>
							<td align="right"><font size=+1><b>DOB: </b><%=objRS("DOB")%>, <b>Age: </b><%=objRS("RecipientAge")%>,
							<b>Gender: </b> <%=objRS("Gender")%>, <b>Race: </b> <%=objRS("Race")%></td>
						</tr>
						<tr>
							<td align="right"><font size=+1> <b>UNOS status: </b><%=objRS3("UNOSStatus")%>, <b>LAS score: </b><%=objRS3("LASScore")%> </td>
							<td align="right"></td>
						</tr>
						<tr>
							<td align="right"><font size=+1><b>Date activated: </b><%=objRS5("StartDate")%>, <b>UWMC #: </b><%=objRS("HospitalNum")%>, <b>SS #: </b><%=objRS("SSN")%></td>
							<td align="right"></td>
						</tr>

						<tr><td colspan="2"><hr></td></tr>
						<tr><td colspan="2"><font size=+1><b>Primary diagnosis: </b><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
							</tr>
						
					</table>
					<hr>
					<%objRS5.Close
					Set objRS5 = Nothing	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1><b>History: </b></td>
							<td><font size=+1><input type=checkbox <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> id=checkbox14 name=checkbox14>HTN</td>
							<td><font size=+1><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> id=checkbox15 name=checkbox15>PVD</td>
							<td><font size=+1><input type=checkbox <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "CHECKED"%>  id=checkbox25 name=checkbox25>PUD</td>
							<td><font size=+1><input type=checkbox <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> id=checkbox17 name=checkbox17>prev. malignancy</td>
							<td><font size=+1><input type=checkbox <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> id=checkbox2 name=checkbox2>CVD</td>
						</tr>
						<tr><td></td>
							<td><font size=+1><input type=checkbox <% If objRS("MI")="Yes" Then Response.Write "CHECKED"%> id=checkbox3 name=checkbox3>MI</td>
							<td align="left" colspan="2"><font size=+1><input type=checkbox <% If objRS("Dyslipidemia")="Yes" Then Response.Write "CHECKED"%> id=checkbox4 name=checkbox4>Dyslipidemia</td>
							<td><font size=+1><input type=checkbox <% If objRS("SleepApnea")="Yes" Then Response.Write "CHECKED"%> id=checkbox18 name=checkbox18>SleepApnea</td>
							<td><font size=+1><input type=checkbox <% If objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "CHECKED"%> id=checkbox26 name=checkbox26>angina/CAD</td>

						</tr>
						<tr>
							<td><font size=+1><b>Lung Risk Factors: </b></td>
							<td><input type=checkbox <% If objRS("IVPulmSepsisEpisode")="Yes" Then Response.Write "CHECKED"%> id=checkbox27 name=checkbox27>IV Treated Pulmonary Sepsis Episode >=2 in last 12 months</td>
							<td ><input type=checkbox <% If objRS("Corticosteroid")="Yes" Then Response.Write "CHECKED"%> id=checkbox28 name=checkbox28>Corticosteroid Dependency >=5mg/day</td>
							<td><input type=checkbox <% If objRS("PanResistantInf")="Yes" Then Response.Write "CHECKED"%> id=checkbox29 name=checkbox29>Pan-Resistant Bacterial Lung Infection</td>
							<td colspan="2"><input type=checkbox <% If objRS("InfIVTherapy")="Yes" Then Response.Write "CHECKED"%> id=checkbox30 name=checkbox30>Infection Requiring IV Drug Therapy within 2/wks prior to listing</td>

						</tr>
					</table>
					<hr>
					<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<%Do While not objRS2.EOF%>
						<tr>
							<td><b>MD: <% If objRS2("Referring")="True" Then Response.Write "Referrer"%>
										<% If objRS2("PCP")="True" Then Response.Write "PCP"%> </b>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%></td>

							<td><%=objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")%></td>
							<td>Phone:</td>
							<td><%=objRS2("Phone")%></td>
						</tr>
						<%
					objRS2.MoveNext
					Loop
					objRS2.Close
					Set objRS2 = Nothing

					Set objParm2 = Nothing
					Set objCmd2 = Nothing%>
					</table>
					<hr>
					<font face="arial" size=+1><b>Allergies:</b> <%=objRS("Allergies")%>
					<br><font face="arial" size=+1><b>Prior of Lung Surgery:</b> <%=objRS("PrevLungSurg")%>
					<br><font face="arial" size=+1><b>Prior of Cardiac Surgery:</b> <%=objRS("PrevCardiacSurg")%>
					<br><font face="arial" size=+1><b>Prior tx:</b>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then Response.Write"<font size=+1><br>Past Transplant(s):"%>

							<%Do While Not objRS1.EOF%>
							<font size=+1><br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write"<font size=+1> failed on: "& objRS1("GFailureDate")%>
							<%If Len(objRS1("Comments"))>0 Then Response.Write"<font size=+1>, comments: "&objRS1("Comments")%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LungTransplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<font size=+1><br>Past UW Transplant(s):"%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LungType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("LungType")&" Lung transplant "%>
							
						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><font face="arial" size=+1><b>Previous abdominal surgery:</b> <%=objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")%>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="15%" ><font size=+1><b>ABO/Rh: </b></td>
						<td width="15%"><font size=+1><%=objRS("ABO")&" "&objRS("Rh")%></td>
						<td width="10%" ><font size=+1><b>Height:</b></td>
						<td width="10%" ><font size=+1><%=objRS("cmHeight")%>cm.</td>
						<td width="10%" ><font size=+1><b>Weight:</b></td>
						<td width="10%"><font size=+1><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%>kg.</td>
						

					</tr>
					
					</table>
					
					<hr>
					<font face="arial" size=-1><b>Special considerations:</b> 
					<%If objRS("AcceptHCV")=True then response.write"Accept HCV antibody positive donor. "%>
					<%If objRS("AcceptHBcAb")=True then response.write"Accept Hep B core antibody positive donor. "%>
					<%=objRS("SpecConsider")%>
					<hr>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, oConn,1 , 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><font size=+1><b>Address: </b><%=objRS("Address")&" "& objRS("Address2")%>
							City, state, zip: <%=objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%> </td>
						<td><font size=+1><b>Travel time: </b><%=objRS("TravelTime")%></td>
					<tr>
						<td><font size=+1><b>Home phone: </b><%=objRS("HomePhone")%> </td>
						<td><font size=+1><b>Work phone: </b><%=objRS("WorkPhone")%> </td>
					</tr>
					<tr>
						<td><font size=+1><b>Pager: </b><%=objRS("Pager")%></td>
						<td><font size=+1><b>Cell phone: </b><%=objRS("CellPhone")%></td>
					</tr>
					<tr>
						<td><font size=+1><b>Alt. Phone: </b><%=objRS("AltPhone")%></td>
						<td></td>
					</tr>
					<tr>
						<td><font size=+1><b>Emergency Contacts: </b></td>
						<td align="right"></td>
					</tr>
					<%Do While Not objRS1.EOF%>

					<tr>
						<td><b><%=objRS1("PriorityNumber")&" "&objRS1("FirstName")&" "&objRS1("LastName")%></b><%="("&objRS1("Relationship")&") "&"Home:"&objRS1("HomePhone")&" Work:"&objRS1("WorkPhone")&" Other:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
						<td></td>
					</tr>

					<%objRS1.MoveNext

							Loop

					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<tr>
						<td><b>Primary Language: </b><%=objRS("PrimLanguage")%>
						<input type=checkbox <% If objRS("Interpreter") Then Response.Write "CHECKED"%> >Interpreter Needed</td>
						<td><b>Form last updated:</b><%=objRS("LastChange")%></td>
					</tr>

					</table>

				<%	'Close and dereference database objects

					objRS3.Close
					Set objRS3 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>