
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

	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  Organ  from Workup where ReferralID=" &Request.QueryString("Referral")&" ", Oconn, 1, 3



' *******************************************************************************************************
' * Step1: Display the activation sheet for liver recipient
' *******************************************************************************************************
		If objRS4("Organ")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportLActiveSheet"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "RefID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" &Request.QueryString("Referral")&" and StopDate Is NULL order by StartDate desc"
					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open strSQL3, Oconn, 1, 3

					strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &Request.QueryString("Referral")&"  order by StartDate asc"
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
						<p><hr color="#191995"></p>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><p><font face="Arial Black"><%=objRS("LastName")&", "& objRS("FirstName")%></font> </td>
							<td align="right"><b>DOB: </b><%=objRS("DOB")%>, <b>Age: </b><%=objRS("RecipientAge")%>,
							<b>Gender: </b> <%=objRS("Gender")%>, <b>Race: </b> <%=objRS("Race")%></td>
						</tr>
						<tr>
							<td><b>Date activated: </b><%=objRS5("StartDate")%>, <b>UWMC #: </b><%=objRS("HospitalNum")%></td>
							<td><b>SS #: </b><%=objRS("SSN")%>, <b>UNOS status: </b><%=objRS3("UNOSStatus")%>, <b>MELD score: </b><%=objRS3("MELDScore")%></td>
						</tr>
						<tr><td colspan="2"><b>Primary diagnosis: </b><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
							</tr>
						<tr><td colspan="2"><b>Other diagnosis: </b><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%>, <%=objRS("OtherLDx")%></td>
						</tr>
					</table>
					<%objRS5.Close
					Set objRS5 = Nothing	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><b>Medical complications: </b></td>
							<td>angina/CAD:</td>
							<td><input type=checkbox <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%>>HTN</td>
							<td><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%>>PVD</td>
							<td>PUD: <%=objRS("PepticUlcer")%></td>
							<td><input type=checkbox <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>>prev. malignancy</td>
						</tr>
						<tr>
							<td></td>
							<td><%=objRS("AnginaCAD")%></td>
							<td><input type=checkbox <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%>>CVD</td>
							<td><input type=checkbox <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%>>COPD</td>
							<td align="right"><input type=checkbox <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%>>PE in last 6 months</td>
							<td><input type=checkbox <% If objRS("Cachexia")="Yes" Then Response.Write "CHECKED"%>>cachexia</td>
						</tr>
						<tr>
							<td><b>Liver complications: </b></td>
							<td><input type=checkbox <% If objRS("Encephalopathy")="Yes" Then Response.Write "CHECKED"%>>encephalopathy</td>
							<td align="right"><input type=checkbox <% If objRS("VaricealBleed2weeks")="Yes" Then Response.Write "CHECKED"%>>variceal bleeding in last 2 weeks</td>
							<td><input type=checkbox <% If objRS("Ascites")="Yes" Then Response.Write "CHECKED"%>>ascites</td>
							<td colspan="2"><input type=checkbox <% If objRS("BactPeritonitis")="Yes" Then Response.Write "CHECKED"%>>spontaneous bacterial peritonitis</td>

						</tr>
					</table>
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
							<td><b>MD: <input type=checkbox <% If objRS2("Referring")="True" Then Response.Write "CHECKED"%>>Referrer
										<input type=checkbox <% If objRS2("PCP")="True" Then Response.Write "CHECKED"%>>PCP </b>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%></td>
							<td>MD Phone:</td>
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
					<br><b>Allergies:</b> <%=objRS("Allergies")%>
					<br><b>Prior tx:</b>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then Response.Write"<br>Past Transplant(s):"%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>
							<%If Len(objRS1("Comments"))>0 Then Response.Write", comments: "&objRS1("Comments")%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<br>Past UW Transplant(s):"%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align="center"><b>ABO/Rh</b></td>
						<td align="center"><b>Antibody screen</b></td>
						<td align="center"><b>CMV</b></td>
						<td align="center"><b>HBsAg</b></td>
						<td align="center"><b>HBsAb</b></td>
						<td align="center"><b>EBV</b></td>
						<td align="center"><b>HepC</b></td>
						<td align="center"><b>Serology date</b></td>
					</tr>
					<tr>
						<td align="center"><%=objRS("ABO")&" "&objRS("Rh")%></td>
						<td align="center"><%=objRS("AntibodyScreen")%></td>
						<td align="center"><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>

					<td align="center"><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
						<td align="center"><%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
						<td align="center"><%If objRS("EBVIgG")="Negative" or objRS("EBVIgM")="Negative" or objRS("EBVDNA")="Negative" then response.write"-"%>
						<%If objRS("EBVIgG")="Positive" or objRS("EBVIgM")="Positive" or objRS("EBVDNA")="Positive" then response.write"+"%></td>
						<td align="center"><%If objRS("HCAb")="Negative" or objRS("HCRIBA")="Negative" or objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" or objRS("HCRIBA")="Positive" or objRS("HCVRNA")="Positive" then response.write"+"%></td>
						<td align="center"><%=objRS("SerologyDate")%></td>
					</tr>
					</table>
					<br><b>Height: </b><%=objRS("cmHeight")%>cm. <b>Weight: </b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%>kg. <b>Weight range: </b><%=objRS("WeightRange")%>kg.
					<br><b>Previous abdominal surgery:</b> <%=objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")%>
					<br><b>Portal vein:</b> <%=objRS("PortalVein")&", details: "&objRS("PortalVeinDetail")%>
					<br><b>Arterial anatomy:</b> <%=objRS("ArterialAnatomy")%>
					<br><b>Special considerations:</b> <%=objRS("SpecConsider")%>
					<br><b>Address: </b><%=objRS("Address")&" "& objRS("Address2")%> <b>Travel time: </b><%=objRS("TravelTime")%>
					<br><b>City, state, zip: </b><%=objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%>
					<br><b>Home phone: </b><%=objRS("HomePhone")%>
					<br><b>Work phone: </b><%=objRS("WorkPhone")%>
					<br><b>Pager: </b><%=objRS("Pager")%>
					<br><b>Cell phone: </b><%=objRS("CellPhone")%>
					<br><b>Other phone: </b><%=objRS("AltPhone")%>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, oConn,1 , 3%>
					<br><b>Emergency Contacts: </b>
					<%Do While Not objRS1.EOF%>


						<br><b><%=objRS1("FirstName")&" "&objRS1("LastName")%></b><%="("&objRS1("Relationship")&") "&"Home:"&objRS1("HomePhone")&" Work:"&objRS1("WorkPhone")&" Other:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%>
						<%objRS1.MoveNext

							Loop

					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

					<br align="right"><b>Date last data updated</b>	<%=objRS("LastChange")%>
						</p>


				<%	'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step1: Display the activation sheet for KP recipient
' *******************************************************************************************************
	Else
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportKPActiveSheet"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "RefID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" &Request.QueryString("Referral")&" and StopDate Is NULL order by StartDate desc"
					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open strSQL3, Oconn, 1, 3

					strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &Request.QueryString("Referral")&"  order by StartDate asc"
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
						<p><hr color="#191995"></p>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><p><font face="Arial Black"><%=objRS("LastName")&", "& objRS("FirstName")%></font> </td>
							<td align="right"><b>DOB: </b><%=objRS("DOB")%>, <b>Age: </b><%=objRS("RecipientAge")%>,
							<b>Gender: </b> <%=objRS("Gender")%>, <b>Race: </b> <%=objRS("Race")%></td>
						</tr>
						<tr>
							<td><b>Date activated: </b><%=objRS5("StartDate")%>, <b>UWMC #: </b><%=objRS("HospitalNum")%></td>
							<td><b>SS #: </b><%=objRS("SSN")%></td>
						</tr>
						<tr><td colspan="2"><b>Primary diagnosis: </b><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
							</tr>
						<tr><td colspan="2"><b>Other diagnosis: </b><%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%>, <%=objRS("OtherDx")%></td>
						</tr>
					</table>
					<%objRS5.Close
					Set objRS5 = Nothing	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><b>Medical complications: </b></td>
							<td>angina/CAD:</td>
							<td><input type=checkbox <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%>>HTN</td>
							<td><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%>>PVD</td>
							<td>PUD: <%=objRS("PepticUlcer")%></td>
							<td><input type=checkbox <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>>prev. malignancy</td>
						</tr>
						<tr>
							<td></td>
							<td><%=objRS("AnginaCAD")%></td>
							<td><input type=checkbox <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%>>CVD</td>
							<td><input type=checkbox <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%>>COPD</td>
							<td align="right"><input type=checkbox <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%>>PE in last 6 months</td>
							<td><input type=checkbox <% If objRS("Cachexia")="Yes" Then Response.Write "CHECKED"%>>cachexia</td>
						</tr>
						<tr>
							<td><b>Diabetic complications: </b></td>
							<td colspan="5"><input type=checkbox <% If objRS("Nephropathy")="Yes" Then Response.Write "CHECKED"%>>nephropathy
							<input type=checkbox <% If objRS("Retinopathy")="Yes" Then Response.Write "CHECKED"%>>retinopathy
							<input type=checkbox <% If objRS("Blindness")="Yes" Then Response.Write "CHECKED"%>>blindness
							<input type=checkbox <% If objRS("Neuropathy")="Yes" Then Response.Write "CHECKED"%>>neuropathy
							<input type=checkbox <% If objRS("Amputation")="Yes" Then Response.Write "CHECKED"%>>amputation
							<input type=checkbox <% If objRS("Gastroparesis")="Yes" Then Response.Write "CHECKED"%>>gastroparesis</td>

						</tr>
					</table>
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
							<td><b>MD: <input type=checkbox <% If objRS2("Referring")="True" Then Response.Write "CHECKED"%>>Referrer
										<input type=checkbox <% If objRS2("PCP")="True" Then Response.Write "CHECKED"%>>PCP </b>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%></td>
							<td>MD Phone:</td>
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
					<br><b>Dialysis type:</b> <%=objRS("DialysisType")%>, <b>center:</b> <%=objRS("DialysisCenter")&" "&objRS("Phone")%>, <b>schedule:</b> <%=objRS("DialysisSchedule")%>, <b>access:</b> <%=objRS("DialysisAccess")%>
					<br><b>Allergies:</b> <%=objRS("Allergies")%>
					<br><b>Height: </b><%=objRS("cmHeight")%>cm. <b>Weight: </b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%>kg.
					<br><b>Prior tx:</b>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then Response.Write"<br>Past Transplant(s):"%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>
							<%If Len(objRS1("Comments"))>0 Then Response.Write", comments: "&objRS1("Comments")%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<br>Past UW Transplant(s):"%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
					<br><b>Previous abdominal surgery:</b> <%=objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="20%"></td>
						<td width="10%" align="center"><b>A</b></td>
						<td width="10%" align="center"><b>B</b></td>
						<td width="10%" align="center"><b>DR</b></td>
						<td width="50%"></td>
					</tr>
					<tr>
						<td><b>HLA typing:</b></td>
						<td align="center"><%=objRS("HLAA1")&", "&objRS("HLAA2")%></td>
						<td align="center"><%=objRS("HLAB1")&", "&objRS("HLAB2")%></td>
						<td align="center"><%=objRS("HLADR1")&", "&objRS("HLADR2")%></td>
						<tD></td>
					</tr>
					</table>
					<%Set oRSA = Server.CreateObject("ADODB.recordset")
					sqltextA="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'A') ORDER BY AgValue "
					oRSA.open sqltextA, oConn, 1, 3

					Set oRSB = Server.CreateObject("ADODB.recordset")
					sqltextB="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'B') ORDER BY AgValue"
					oRSB.open sqltextB, oConn, 1, 3

					Set oRSDR = Server.CreateObject("ADODB.recordset")
					sqltextDR="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR'  ORDER BY AgValue"
					oRSDR.open sqltextDR, oConn, 1, 3

					Set oRSBW = Server.CreateObject("ADODB.recordset")
					sqltextBW="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='BW'  ORDER BY AgValue"
					oRSBW.open sqltextBW, oConn, 1, 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="20%"></td>
						<td width="20%" align="center"><b>A</b></td>
						<td width="20%" align="center"><b>B</b></td>
						<td width="20%" align="center"><b>DR</b></td>
						<td width="20%" align="center"><b>BW</b></td>
					</tr>
					<tr>
						<td><b>Unacceptable antigens:</b></td>
						<td align="center"><% Do While Not oRSA.EOF%><%=oRSA("AgValue")%> - <%oRSA.MoveNext
										Loop%></td>
						<td align="center"><% Do While Not oRSB.EOF%><%=oRSB("AgValue")%> - <%oRSB.MoveNext
										Loop%></td>
						<td align="center"><% Do While Not oRSDR.EOF%><%=oRSDR("AgValue")%> - <%oRSDR.MoveNext
										Loop%></td>
						<td align="center"><% Do While Not oRSBW.EOF%><%=oRSBW("AgValue")%> - <%oRSBW.MoveNext
										Loop%></td>
					</tr>
					</table>
					<%oRSA.Close
					Set oRSA = Nothing
					oRSB.Close
					Set oRSB = Nothing
					oRSDR.Close
					Set oRSDR = Nothing
					oRSBW.Close
					Set oRSBW = Nothing	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="9%" align="center"><b>ABO/Rh</b></td>
						<td width="8%" align="center"><b>PRA I</b></td>
						<td width="8%" align="center"><b>PRA II</b></td>
						<td width="8%" align="center"><b>PRA risk</b></td>
						<td width="8%" align="center"><b>CMV</b></td>
						<td width="8%" align="center"><b>HBsAg</b></td>
						<td width="8%" align="center"><b>HBsAb</b></td>
						<td width="8%" align="center"><b>EBV</b></td>
						<td width="8%" align="center"><b>HepC</b></td>
						<td width="9%" align="center"><b>Serology date</b></td>
						<td width="9%" align="center"><b># of transfusions</b></td>
						<td width="9%" align="center"><b>latest transfusion</b></td>
					</tr>
					<tr>
						<td align="center"><%=objRS("ABO")&" "&objRS("Rh")%></td>
						<td align="center"><%=objRS("PRAClass1")%></td>
						<td align="center"><%=objRS("PRAClass2")%></td>
						<td align="center"><%=objRS("PRARisk")%></td>
						<td align="center"><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>

						<td align="center"><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
						<td align="center"><%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
						<td align="center"><%If objRS("EBVIgG")="Negative" or objRS("EBVIgM")="Negative" or objRS("EBVDNA")="Negative" then response.write"-"%>
						<%If objRS("EBVIgG")="Positive" or objRS("EBVIgM")="Positive" or objRS("EBVDNA")="Positive" then response.write"+"%></td>
						<td align="center"><%If objRS("HCAb")="Negative" or objRS("HCRIBA")="Negative" or objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" or objRS("HCRIBA")="Positive" or objRS("HCVRNA")="Positive" then response.write"+"%></td>
						<td align="center"><%=objRS("SerologyDate")%></td>
						<td align="center"><%=objRS("NumberTransfu")%></td>
						<td align="center"><%=objRS("LastTransfusion")%></td>
					</tr>
					</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><b>Risk factors: </b></td>
							<td width="20%"><input type=checkbox <% If objRS("PsychoRisk")="Yes" Then Response.Write "CHECKED"%>>psychosocial</td>
							<td width="15%"><input type=checkbox <% If objRS("PreviousTx")="Yes" Then Response.Write "CHECKED"%>>re-tx</td>
							<td width="50%"><input type=checkbox <% If objRS("BMI")>31 Then Response.Write "CHECKED"%>>BMI > 31</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox <% If objRS("RecipientAge")>65 Then Response.Write "CHECKED"%>>age > 65</td>
							<td><input type=checkbox <% If objRS("Diabetes")="Insulin Dependent Diabetes" Then Response.Write "CHECKED"%>>IDDM</td>
							<td><input type=checkbox <% If objRS("FirstDialysis")< (Date-3650) Then Response.Write "CHECKED"%>>dialysis > 10 years</td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox <% If objRS("Race")="African American" or objRS("Ethnicity")="Hispanic/Latino" Then Response.Write "CHECKED"%>>race (black or hispanic)</td>
							<td ><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%>>PVD</td>
							<td><input type=checkbox <% If objRS("FunctionStatus")="Performs Activities of Daily Living with Total Assistance. NYHA Cls IV" or objRS("FunctionStatus")="Not Applicable (ex. Hospitalized)" Then Response.Write "CHECKED"%>>homebound or N.A.</td>
						</tr>
					</table>
					<br><b>Other risk factors:</b> <%=objRS("OtherFactors")%>
					<br><b>Special considerations:</b> <%=objRS("SpecConsider")%>
					<br><b>Address: </b><%=objRS("Address")&" "& objRS("Address2")%> <b>Travel time: </b><%=objRS("TravelTime")%>
					<br><b>City, state, zip: </b><%=objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%>
					<br><b>Home phone: </b><%=objRS("HomePhone")%>
					<br><b>Work phone: </b><%=objRS("WorkPhone")%>
					<br><b>Pager: </b><%=objRS("Pager")%>
					<br><b>Cell phone: </b><%=objRS("CellPhone")%>
					<br><b>Other phone: </b><%=objRS("AltPhone")%>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, oConn,1 , 3%>
					<br><b>Emergency Contacts: </b>
					<%Do While Not objRS1.EOF%>


						<br><b><%=objRS1("FirstName")&" "&objRS1("LastName")%></b><%="("&objRS1("Relationship")&") "&"Home:"&objRS1("HomePhone")&" Work:"&objRS1("WorkPhone")&" Other:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%>
						<%objRS1.MoveNext

							Loop

					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

					<br align="right"><b>Date last data updated</b>	<%=objRS("LastChange")%>
						</p>


				<%	'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
	End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>