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
					Dim objRS6
					Dim strSQL6
					Dim oRSC
					Dim sqltextC
					Dim oRSDQB1
					Dim sqltextDQB1
					Dim oRSDQA1
					Dim sqltextDQA1
					Dim oRSDPB1
					Dim sqltextDPB1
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
					
					objParm.Value = RecordReferralID
					
					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" &RecordReferralID&" and StopDate Is NULL order by StartDate desc"
					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open strSQL3, Oconn, 1, 3

					strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &RecordReferralID&"  order by StartDate asc"
					Set objRS5 = Server.CreateObject("ADODB.Recordset")
					objRS5.Open strSQL5, Oconn, 1, 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size=+1>UWMC Transplant Program</font></td>
						<td align="right"><p><font face="Arial Black" color="#191995" ><%=objRS("OrganSubType")&" "&objRS("Organ")%></font></td>
					</tr>
					<tr>
						<td><p><font face="Arial Black" color="#191995" >Activation Form</font></p></td>
						<td align="right"><p><font face="Arial Black" color="#191995" ><%=objRS("PatientStatus")%></font></p></td>
					</tr>
					</table>
						<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1 ><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></font> </td>
							<td align="right"><font size=+1><b>DOB: </b><%=objRS("DOB")%>, <b>Age: </b><%=objRS("RecipientAge")%>,
							<b>Gender: </b> <%=objRS("Gender")%>, <b>Race: </b> <%=objRS("Race")%></td>
						</tr>
						<tr>
							<td align="right"><font size=+1> <b>UNOS status: </b><%=objRS3("UNOSStatus")%>, <b>MELD score: </b><%=objRS3("MELDScore")%> </td>
							<td align="right"></td>
						</tr>
						<tr>
							<td align="right"><font size=+1><b>Date activated: </b><%=objRS5("StartDate")%>, <b>UWMC #: </b><%=objRS("HospitalNum")%>, <b>SS #: </b><%=objRS("SSN")&" "%> <%=objRS("AltSSN")%></td>
							<td align="right"></td>
						</tr>

						<tr><td colspan="2"><hr></td></tr>
						<tr><td colspan="2"><font size=+1><b>Primary diagnosis: </b><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
							</tr>
						<tr><td colspan="2"><font size=+1><b>Other diagnosis: </b><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%>, <%=objRS("OtherLDx")%></td>
						</tr>
					</table>
					<hr>
					<%objRS5.Close
					Set objRS5 = Nothing	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1><b>Complications: </b></td>
							<td><font size=+1><input type=checkbox <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> id=checkbox14 name=checkbox14>HTN</td>
							<td><font size=+1><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> id=checkbox15 name=checkbox15>PVD</td>
							<td><font size=+1><input type=checkbox <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "CHECKED"%>  id=checkbox25 name=checkbox25>PUD</td>
							<td><font size=+1><input type=checkbox <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> id=checkbox17 name=checkbox17>prev. malignancy</td>
							<td><font size=+1><input type=checkbox <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> id=checkbox2 name=checkbox2>CVD</td>
						</tr>
						<tr><td></td>
							<td><font size=+1><input type=checkbox <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%> id=checkbox3 name=checkbox3>COPD</td>
							<td align="left" colspan="2"><font size=+1><input type=checkbox <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%> id=checkbox4 name=checkbox4>PE in last 6 months</td>
							<td><font size=+1><input type=checkbox <% If objRS("Cachexia")="Yes" Then Response.Write "CHECKED"%> id=checkbox18 name=checkbox18>cachexia</td>
							<td><font size=+1><input type=checkbox <% If objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" or objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "CHECKED"%> id=checkbox26 name=checkbox26>angina/CAD</td>

						</tr>
						<tr>
							<td><font size=+1><b>Liver Complications: </b></td>
							<td><input type=checkbox <% If objRS("Encephalopathy")="Yes" or objRS("Encephalopathy")="1" or objRS("Encephalopathy")="2"  or objRS("Encephalopathy")="3" or objRS("Encephalopathy")="4" Then Response.Write "CHECKED"%> id=checkbox27 name=checkbox27>encephalopathy</td>
							<td ><input type=checkbox <% If objRS("VaricealBleed2weeks")="Yes" Then Response.Write "CHECKED"%> id=checkbox28 name=checkbox28>variceal bleeding in last 2 weeks</td>
							<td><input type=checkbox <% If objRS("Ascites")="Yes" Then Response.Write "CHECKED"%> id=checkbox29 name=checkbox29>ascites</td>
							<td colspan="2"><input type=checkbox <% If objRS("BactPeritonitis")="Yes" Then Response.Write "CHECKED"%> id=checkbox30 name=checkbox30>spontaneous bacterial peritonitis</td>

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
					<br><font face="arial" size=+1><b>History of Portal vein:</b> <%=objRS("PortalVein")&", details: "&objRS("PortalVeinDetail")%>
					<br><font face="arial" size=+1><b>Arterial anatomy:</b> <%=objRS("ArterialAnatomy")%>
					<hr><font face="arial" size=+1><b>Prior tx:</b>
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
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<font size=+1><br>Past UW Transplant(s):"%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "%>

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
						<td width="15%" ><font size=+1><b>Weight range:</b></td>
						<td width="15%" ><font size=+1><%=objRS("WeightRange")%>kg.</td>

					</tr>
					<tr>
						<td colspan="2"><font size=+1><b>Antibody screen: </b></td>
						<td colspan="6" ><font size=+1><%=objRS("AntibodyScreen")%></td>
					</tr>
					</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td width="15%"><font size=+1><b>Serologies:</b></td>
						<td width="10%"><font size=+1>CMV <%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
						<td width="10%" ><font size=+1>EBV <%If objRS("EBVIgG")="Negative" or objRS("EBVIgM")="Negative" or objRS("EBVDNA")="Negative" then response.write"-"%>
						<%If objRS("EBVIgG")="Positive" or objRS("EBVIgM")="Positive" or objRS("EBVDNA")="Positive" then response.write"+"%></td>
						<td width="12%" ><font size=+1>HBsAg <%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
						<td width="12%"><font size=+1>HBsAb <%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
						<td width="10%"><font size=+1>HCV <%If objRS("HCAb")="Negative" or objRS("HCRIBA")="Negative" or objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" or objRS("HCRIBA")="Positive" or objRS("HCVRNA")="Positive" then response.write"+"%></td>
						<td width="31%" ><font size=+1>date: <%=objRS("SerologyDate")%></td>
					</tr>
					</table>
					<hr>
					<font face="arial" size=-1><b>Special considerations:</b> 
					<%If objRS("AcceptHCV")="1" then response.write"Accept HCV antibody positive donor. "%>
					<%If objRS("AcceptHBcAb")="1" then response.write"Accept Hep B core antibody positive donor. "%>
					<%If objRS("AcceptExtCorpLiver")="1" then response.write"Accept extra corporeal liver. "%>
					<%If objRS("AcceptSegmentalLiver")="1" then response.write"Accept segmental liver. "%>
					<%If objRS("AcceptExtendedLiver")="1" then response.write"Accept extended donor liver. "%>
					<%If objRS("AcceptNoRiskDonor")="1" then response.write"Accept only donor with no known risk. "%>
					<%If objRS("AcceptCardiacDeath")="1" then response.write"Accept a donor after cardiac death. "%>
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
					
' *******************************************************************************************************
' * Step2: Display the activation sheet for liver recipient
' *******************************************************************************************************
		ElseIf objRS4("Organ")="Intestine" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportIActiveSheet"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "RefID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					
					objParm.Value = RecordReferralID
					
					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" &RecordReferralID&" and StopDate Is NULL order by StartDate desc"
					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open strSQL3, Oconn, 1, 3

					strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &RecordReferralID&"  order by StartDate asc"
					Set objRS5 = Server.CreateObject("ADODB.Recordset")
					objRS5.Open strSQL5, Oconn, 1, 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size=+1>UWMC Transplant Program</font></td>
						<td align="right"><p><font face="Arial Black" color="#191995" ><%=objRS("OrganSubType")&" "&objRS("Organ")%></font></td>
					</tr>
					<tr>
						<td><p><font face="Arial Black" color="#191995" >Activation Form</font></p></td>
						<td align="right"><p><font face="Arial Black" color="#191995" ><%=objRS("PatientStatus")%></font></p></td>
					</tr>
					</table>
						<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td><font size=+1 ><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></font> </td>
							<td align="right"><font size=+1><b>DOB: </b><%=objRS("DOB")%>, <b>Age: </b><%=objRS("RecipientAge")%>,
							<b>Gender: </b> <%=objRS("Gender")%>, <b>Race: </b> <%=objRS("Race")%></td>
						</tr>
						<tr>
							<td align="right"><font size=+1> <b>UNOS status: </b><%=objRS3("UNOSStatus")%></td>
							<td align="right"></td>
						</tr>
						<tr>
							<td align="right"><font size=+1><b>Date activated: </b><%=objRS5("StartDate")%>, <b>UWMC #: </b><%=objRS("HospitalNum")%>, <b>SS #: </b><%=objRS("SSN")&" "%> <%=objRS("AltSSN")%></td>
							<td align="right"></td>
						</tr>

						<tr><td colspan="2"><hr></td></tr>
						<tr><td colspan="2"><font size=+1><b>Primary diagnosis: </b><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
							</tr>
						<tr><td colspan="2"><font size=+1><b>Other diagnosis: </b><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%>, <%=objRS("OtherDx")%></td>
						</tr>
					</table>
					<hr>
					<%objRS5.Close
					Set objRS5 = Nothing	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td><font size=+1><b>Complications: </b></td>
							<td><font size=+1><input type=checkbox <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("syshypertension")="yes" then response.write "checked"%>1 name=checkbox14>HTN</td>
							<td><font size=+1><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("pvd")="yes" then response.write "checked"%>1 name=checkbox15>PVD</td>
							<td><font size=+1><input type=checkbox <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "CHECKED"%>  id=Checkbox <% if objrs("pepticulcer")="yes, drug treated" or objrs("pepticulcer")="yes, not drug treated" or objrs("pepticulcer")="yes, treatment unknown" then response.write "checked"%>1 name=checkbox25>PUD</td>
							<td><font size=+1><input type=checkbox <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("malignancy")="yes" then response.write "checked"%>1 name=checkbox17>prev. malignancy</td>
							<td><font size=+1><input type=checkbox <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("cvd")="yes" then response.write "checked"%>1 name=checkbox2>CVD</td>
						</tr>
						<tr><td></td>
							<td><font size=+1><input type=checkbox <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("copd")="yes" then response.write "checked"%>1 name=checkbox3>COPD</td>
							<td align="left" colspan="2"><font size=+1><input type=checkbox <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("pe6months")="yes" then response.write "checked"%>1 name=checkbox4>PE in last 6 months</td>
							<td><font size=+1><input type=checkbox <% If objRS("Cachexia")="Yes" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("cachexia")="yes" then response.write "checked"%>1 name=checkbox18>cachexia</td>
							<td><font size=+1><input type=checkbox <% If objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" or objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "CHECKED"%> id=Checkbox <% if objrs("anginacad")="angina, unstable" or objrs("anginacad")="angina, stable" or objrs("anginacad")="angina, stability unknown" or objrs("anginacad")="yes, and documented coronary artery disease" or objrs("anginacad")="yes, and no documented coronary artery disease" or objrs("anginacad")="yes, but coronary artery disease unknown" then response.write "checked"%>1 name=checkbox26>angina/CAD</td>

						</tr>
						<tr>
							<td><font size=+1><b>Intestine Complications: </b></td>
							<td><input type=checkbox <% If objRS("ExhVascAccess")="Yes" Then Response.Write "CHECKED"%> >Exhausted Vascular Access</td>
							<td ><input type=checkbox <% If objRS("LDysfunction")="Yes" Then Response.Write "CHECKED"%> >Liver Dysfunction</td>
							<td><input type=checkbox <% If objRS("Neoplasm")="Yes" Then Response.Write "CHECKED"%> >Intestine Neoplasm</td>
							<td ><input type=checkbox <% If objRS("PortoVeinThromb")="Yes" Then Response.Write "CHECKED"%> >Hx Porto Vein Thrombosis</td>
							<td ><input type=checkbox <% If objRS("TIPSS")="Yes" Then Response.Write "CHECKED"%> > Hx TIPSS</td>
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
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
					<br><font face="arial" size=+1><b>Arterial anatomy:</b> <%=objRS("ArterialAnatomy")%>
					<hr><font face="arial" size=+1><b>Prior tx:</b>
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
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<font size=+1><br>Past UW Transplant(s):"%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><font face="arial" size=+1><b>Previous abdominal surgery:</b> <%=objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")%>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
					<tr>
						<td width="15%" ><font size=+1><b>ABO/Rh: </b></td>
						<td width="15%"><font size=+1><%=objRS("ABO")&" "&objRS("Rh")%></td>
						<td width="10%" ><font size=+1><b>Height:</b></td>
						<td width="10%" ><font size=+1><%=objRS("cmHeight")%>cm.</td>
						<td width="10%" ><font size=+1><b>Weight:</b></td>
						<td width="10%"><font size=+1><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%>kg.</td>
						<td width="15%" ><font size=+1><b>Weight range:</b></td>
						<td width="15%" ><font size=+1><%=objRS("WeightRange")%>kg.</td>

					</tr>
					
					</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
					<tr><td width="15%"><font size=+1><b>Serologies:</b></td>
						<td width="10%"><font size=+1>CMV <%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
						<td width="10%" ><font size=+1>EBV <%If objRS("EBVIgG")="Negative" or objRS("EBVIgM")="Negative" or objRS("EBVDNA")="Negative" then response.write"-"%>
						<%If objRS("EBVIgG")="Positive" or objRS("EBVIgM")="Positive" or objRS("EBVDNA")="Positive" then response.write"+"%></td>
						<td width="12%" ><font size=+1>HBsAg <%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
						<td width="12%"><font size=+1>HBsAb <%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
						<td width="10%"><font size=+1>HCV <%If objRS("HCAb")="Negative" or objRS("HCRIBA")="Negative" or objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" or objRS("HCRIBA")="Positive" or objRS("HCVRNA")="Positive" then response.write"+"%></td>
						<td width="31%" ><font size=+1>date: <%=objRS("SerologyDate")%></td>
					</tr>
					</table>
					<hr>
					<font face="arial" size=-1><b>Special considerations:</b> 
					<%If objRS("AcceptHCV")="1" then response.write"Accept HCV antibody positive donor. "%>
					<%If objRS("AcceptHBcAb")="1" then response.write"Accept Hep B core antibody positive donor. "%>
					<%If objRS("AcceptCardiacDeath")="1" then response.write"Accept a donor after cardiac death. "%>
					<%=objRS("SpecConsider")%>
					<hr>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, oConn,1 , 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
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
						<input type=checkbox <% If objRS("Interpreter") Then Response.Write "CHECKED"%> ID=Checkbox <% if objrs("interpreter") then response.write "checked"%>1 NAME=Checkbox <% if objrs("interpreter") then response.write "checked"%>1>Interpreter Needed</td>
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
					objParm.Value = RecordReferralID

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" &RecordReferralID&" and IsNull(StopDate, 0)=0 order by StartDate desc"
					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open strSQL3, Oconn, 1, 3

					strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &RecordReferralID&"  order by StartDate asc"
					Set objRS5 = Server.CreateObject("ADODB.Recordset")
					objRS5.Open strSQL5, Oconn, 1, 3
					
					strSQL6 = "Select MeasureDate from max_adm.BodyMeasure Where PatientID =" &Request.QueryString("ID")&" and ISNull(HeightCm, 0)<>0 order by MeasureDate desc"
					Set objRS6 = Server.CreateObject("ADODB.Recordset")
					objRS6.Open strSQL6, Oconn, 1, 3%>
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
							<td><font size=+1 ><b><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></b></td>
							<td align="right"><font size=+1><b>DOB: </b><%=objRS("DOB")%>, <b>Age: </b><%=objRS("RecipientAge")%>,
							<b>Gender: </b> <%=objRS("Gender")%>, <b>Race: </b> <%=objRS("Race")%></td>
						</tr>
						<tr>
							<td><font size=+1><b>Date activated: </b><%=objRS5("StartDate")%></td>
							<td><font size=+1><b>UWMC #: </b><%=objRS("HospitalNum")%>, <b>SS #: </b><%=objRS("SSN")&" "%> <%=objRS("AltSSN")%></td>

						</tr>
						<tr><td colspan="2"><hr></td></tr>
						<tr><td colspan="2"><font size=+1><b>Primary diagnosis: </b><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
							</tr>
						<tr><td colspan="2"><font size=+1><b>Other diagnosis: </b><%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%>, <%=objRS("OtherDx")%></td>
						</tr>
						<tr><td colspan="2"><font size=+1><b>Height: </b><%=objRS("PPrimDx")%>, Weight:<%=objRS("OtherDx")%></td>
						</tr>
						<tr><td colspan="2"><hr></td></tr>
					</table>
					<%objRS5.Close
					Set objRS5 = Nothing	%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1><b>Complications: </b></td>
							<td><font size=+1><input type=checkbox <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%>>HTN</td>
							<td><font size=+1><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%>>PVD</td>
							<td><font size=+1><input type=checkbox <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "CHECKED"%>>PUD</td>
							<td><font size=+1><input type=checkbox <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>>prev. malignancy</td>
							<td><font size=+1><input type=checkbox <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> >CVD</td>
						</tr>
						<tr><td></td>
							<td><font size=+1><input type=checkbox <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%> >COPD</td>
							<td align="left" colspan="2"><font size=+1><input type=checkbox <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%>>PE in last 6 months</td>
							<td><font size=+1><input type=checkbox <% If objRS("Cachexia")="Yes" Then Response.Write "CHECKED"%>>cachexia</td>
							<td><font size=+1><input type=checkbox <% If objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" or objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "CHECKED"%> >angina/CAD</td>

						</tr>
						<tr>
							<td colspan="2" align="right"><font size=+1><b>Diabetic Complications: </b></td>
							<td colspan="2"><font size=+1><input type=checkbox <% If objRS("Nephropathy")="Yes" Then Response.Write "CHECKED"%>>nephropathy</td>
							<td><font size=+1><input type=checkbox <% If objRS("Retinopathy")="Yes" Then Response.Write "CHECKED"%>>retinopathy</td>
							<td><font size=+1><input type=checkbox <% If objRS("Blindness")="Yes" Then Response.Write "CHECKED"%>>blindness</td>
						</tr>
						<tr><td></td>
							<td></td>
							<td colspan="2"><font size=+1><input type=checkbox <% If objRS("Neuropathy")="Yes" Then Response.Write "CHECKED"%>>neuropathy</td>
							<td><font size=+1><input type=checkbox <% If objRS("Amputation")="Yes" Then Response.Write "CHECKED"%>>amputation</td>
							<td><font size=+1><input type=checkbox <% If objRS("Gastroparesis")="Yes" Then Response.Write "CHECKED"%>>gastroparesis</td>

						</tr>
						<tr><td colspan="6"><hr></td></tr>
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
					<font face="arial" size=+1><b>Dialysis type:</b> <%=objRS("DialysisType")%>, <b>center:</b> <%=objRS("DialysisCenter")&" "&objRS("Phone")%>, <b>schedule:</b> <%=objRS("DialysisSchedule")%>, <b>access:</b> <%=objRS("DialysisAccess")%></font>
					<hr>
					<font face="arial" size=+1><b>Allergies:</b> <%=objRS("Allergies")%></font>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><font size=+1><b>Risk factors: </b></td>
							<td width="20%"><font size=+1><input type=checkbox <% If objRS("PsychoRisk")="Yes" Then Response.Write "CHECKED"%> id=checkbox5 name=checkbox5>psychosocial</td>
							<td width="15%"><font size=+1><input type=checkbox <% If objRS("PreviousTx")="Yes" Then Response.Write "CHECKED"%> id=checkbox6 name=checkbox6>re-tx</td>
							<td width="15%"><font size=+1><input type=checkbox <% If objRS("BMI")>31 Then Response.Write "CHECKED"%> id=checkbox7 name=checkbox7>BMI>31</td>
							<td width="15%"><font size=+1><input type=checkbox <% If objRS("RecipientAge")>65 Then Response.Write "CHECKED"%> id=checkbox8 name=checkbox8>age>65</td>
							<td width="20%"><font size=+1><input type=checkbox <% If objRS("Diabetes")="Insulin Dependent Diabetes"  or objRS("Diabetes")="Type I" Then Response.Write "CHECKED"%> id=checkbox9 name=checkbox9>IDDM</td>
							</tr>
						<tr>
							<td></td>
							<td><font size=+1><input type=checkbox <% If objRS("FirstDialysis")< (Date-3650) Then Response.Write "CHECKED"%> id=checkbox10 name=checkbox10>dialysis>10 yrs</td>
							<td colspan="2"><font size=+1><input type=checkbox <% If objRS("Race")="Black or African American" or objRS("Race")="Hispanic/Latino" Then Response.Write "CHECKED"%> id=checkbox11 name=checkbox11>race (black or hispanic)</td>
							<td ><font size=+1><input type=checkbox <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> id=checkbox12 name=checkbox12>PVD</td>
							<td><font size=+1><input type=checkbox <% If objRS("FunctionStatus")="Performs Activities of Daily Living with Total Assistance. NYHA Cls IV" or objRS("FunctionStatus")="Not Applicable (ex. Hospitalized)" Then Response.Write "CHECKED"%> id=checkbox13 name=checkbox13>homebound</td>
						</tr>
					</table>
					<hr>
					<font face="arial" size=+1><b>Prior tx:</b>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then Response.Write"<font size=+1><br>Past Transplant(s):"%>

							<%Do While Not objRS1.EOF%>
							<font size=+1><br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" <font size=+1>failed on: "& objRS1("GFailureDate")%>
							<%If Len(objRS1("Comments"))>0 Then Response.Write"<font size=+1>, comments: "&objRS1("Comments")%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<font size=+1><br>Past UW Transplant(s):"%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write"<font size=+1><br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
					<br><font face="arial" size=+1><b>Previous abdominal surgery:</b> <%=objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")%>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="10%" ><font size=+1><b>ABO/Rh: </b></td>
						<td width="30%"><font size=+1><%=objRS("ABO")&" "&objRS("Rh")%></td>
						<td width="10%" ><font size=+1><b>Height:</b></td>
						<td width="20%" ><font size=+1><%=objRS("cmHeight")%>cm.</td>
						<td width="10%" ><font size=+1><b>Weight:</b></td>
						<td width="20%"><font size=+1><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%>kg. Date: <%if not objRS6.EOF then response.write objRS6("MeasureDate")%></td>
					</tr>
					<tr>
						<td ><font size=+1><b>HLA:</b></td>
						<td ><font size=+1>A <%=objRS("HLAA1")&", "&objRS("HLAA2")%>
						B <%=objRS("HLAB1")&", "&objRS("HLAB2")%>
						
						BW4 <%=objRS("HLABW4")&", "%>
						BW6 <%=objRS("HLABW6")&", "%>
						DR <%=objRS("HLADR1")&", "&objRS("HLADR2")%></td>
						<td ><font size=+1><b>PRA 1: </b><%=objRS("PRAClass1")%>
						<td ><font size=+1><b>PRA 2: </b><%=objRS("PRAClass2")%></td>
						<td ><font size=+1><b>CPRA:</b></td>
						<td ><font size=+1><%=objRS("CPRA")%></td>
					</tr>
					</table>
					<%objRS6.Close
					Set objRS6 = Nothing	%>

					<%Set oRSA = Server.CreateObject("ADODB.recordset")
					sqltextA="Select * from UnacceptableAg where (ReferralID = " &RecordReferralID&") and (AntigenType = 'A') ORDER BY AgValue "
					oRSA.open sqltextA, oConn, 1, 3

					Set oRSB = Server.CreateObject("ADODB.recordset")
					sqltextB="Select * from UnacceptableAg where (ReferralID = " &RecordReferralID&") and (AntigenType = 'B') ORDER BY AgValue"
					oRSB.open sqltextB, oConn, 1, 3

					Set oRSDR = Server.CreateObject("ADODB.recordset")
					sqltextDR="Select * from UnacceptableAg where ReferralID = " &RecordReferralID&" and AntigenType='DR'  ORDER BY AgValue"
					oRSDR.open sqltextDR, oConn, 1, 3

					Set oRSBW = Server.CreateObject("ADODB.recordset")
					sqltextBW="Select * from UnacceptableAg where ReferralID = " &RecordReferralID&" and AntigenType='BW'  ORDER BY AgValue"
					oRSBW.open sqltextBW, oConn, 1, 3
					
					Set oRSC = Server.CreateObject("ADODB.recordset")
					sqltextC="Select * from UnacceptableAg where (ReferralID = " &RecordReferralID&") and (AntigenType = 'C') ORDER BY AgValue"
					oRSC.open sqltextC, oConn, 1, 3
					
					Set oRSDQB1 = Server.CreateObject("ADODB.recordset")
					sqltextDQB1="Select * from UnacceptableAg where ReferralID = " &RecordReferralID&" and AntigenType='DQB1' ORDER BY AgValue"
					oRSDQB1.open sqltextDQB1, oConn, 1, 3
					
					Set oRSDQA1 = Server.CreateObject("ADODB.recordset")
					sqltextDQA1="Select * from UnacceptableAg where ReferralID = " &RecordReferralID&" and AntigenType='DQA1' ORDER BY AgTextValue"
					oRSDQA1.open sqltextDQA1, oConn, 1, 3
					
					Set oRSDPB1 = Server.CreateObject("ADODB.recordset")
					sqltextDPB1="Select * from UnacceptableAg where ReferralID = " &RecordReferralID&" and AntigenType='DPB1' ORDER BY AgTextValue"
					oRSDPB1.open sqltextDPB1, oConn, 1, 3
					
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="40%"></td>
						<td width="15%" align="center"><font size=+1><b>A</b></td>
						<td width="15%" align="center"><font size=+1><b>B</b></td>
						
						<td width="15%" align="center"><font size=+1><b>BW</b></td>
						<td width="15%" align="center"><font size=+1><b>C</b></td>
					</tr>
					<tr>
						<td><font size=+1><b>Unacceptable antigens:</b></td>
						<td align="center"><font size=+1><% Do While Not oRSA.EOF%><%if len(oRSA("AgTextValue"))>0 then response.write oRSA("AgTextValue") else response.write oRSA("AgValue")%> - <%oRSA.MoveNext
										Loop%></td>
						<td align="center"><font size=+1><% Do While Not oRSB.EOF%><%if len(oRSB("AgTextValue"))>0 then response.write oRSB("AgTextValue") else response.write oRSB("AgValue")%> - <%oRSB.MoveNext
										Loop%></td>
						
						<td align="center"><font size=+1><% Do While Not oRSBW.EOF%><%if len(oRSBW("AgTextValue"))>0 then response.write oRSBW("AgTextValue") else response.write oRSBW("AgValue")%> - <%oRSBW.MoveNext
										Loop%></td>
						<td align="center"><font size=+1><% Do While Not oRSC.EOF%><%if len(oRSC("AgTextValue"))>0 then response.write oRSC("AgTextValue") else response.write oRSC("AgValue")%> - <%oRSC.MoveNext
										Loop%></td>				
									
					</tr>
					<tr>
						<td width="40%"></td>
						<td width="15%" align="center"><font size=+1><b>DR</b></td>
						<td width="15%" align="center"><font size=+1><b>DQB1</b></td>
						<td width="15%" align="center"><font size=+1><b>DQA1</b></td>
						<td width="15%" align="center"><font size=+1><b>DPB1</b></td>
					</tr>
					<tr>
						<td><font size=+1></td>
						<td align="center"><font size=+1><% Do While Not oRSDR.EOF%><%if len(oRSDR("AgTextValue"))>0 then response.write oRSDR("AgTextValue") else response.write oRSDR("AgValue")%> - <%oRSDR.MoveNext
										Loop%></td>	
						<td align="center"><font size=+1><% Do While Not oRSDQB1.EOF%><%if len(oRSDQB1("AgTextValue"))>0 then response.write oRSDQB1("AgTextValue") else response.write oRSDQB1("AgValue")%> - <%oRSDQB1.MoveNext
										Loop%></td>
						<td align="center"><font size=+1><% Do While Not oRSDQA1.EOF%><%=oRSDQA1("AgTextValue")%> - <%oRSDQA1.MoveNext
										Loop%></td>
						<td align="center"><font size=+1><% Do While Not oRSDPB1.EOF%><%=oRSDPB1("AgTextValue")%> - <%oRSDPB1.MoveNext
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
					Set oRSBW = Nothing	
					oRSC.Close
					Set oRSC = Nothing
					oRSDQB1.Close
					Set oRSDQB1 = Nothing
					oRSDQA1.Close
					Set oRSDQA1 = Nothing
					oRSDPB1.Close
					Set oRSDPB1 = Nothing%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td width="15%"><font size=+1><b>Serologies:</b></td>
						<td width="10%"><font size=+1>CMV <%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
						<td width="10%" ><font size=+1>EBV <%If objRS("EBVIgG")="Negative" or objRS("EBVIgM")="Negative" or objRS("EBVDNA")="Negative" then response.write"-"%>
						<%If objRS("EBVIgG")="Positive" or objRS("EBVIgM")="Positive" or objRS("EBVDNA")="Positive" then response.write"+"%></td>
						<td width="12%" ><font size=+1>HBsAg <%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
						<td width="12%"><font size=+1>HBsAb <%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
						<td width="10%"><font size=+1>HCV <%If objRS("HCAb")="Negative" or objRS("HCRIBA")="Negative" or objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" or objRS("HCRIBA")="Positive" or objRS("HCVRNA")="Positive" then response.write"+"%></td>
						<td width="31%" ><font size=+1>date: <%=objRS("SerologyDate")%></td>
					</tr>
					<tr>
						<td ><font size=+1><b>Transfusions:</b></td>
						<td align="left"><font size=+1><%=objRS("NumberTransfu")%></td>
						<td colspan="3"><font size=+1><b>Date of last transfusion:</b></td>
						<td colspan="2"><font size=+1><%=objRS("LastTransfusion")%></td>
					</tr>
					</table>
					<hr>
					<font face="arial"><b>Special considerations:</b> 
					<%If objRS("AcceptHCV")="1" then response.write"Accept HCV antibody positive donor. "%>
					<%If objRS("AcceptHBcAb")="1" then response.write"Accept Hep B core antibody positive donor. "%>
					<%If objRS("AcceptExtCorpKP")="1" then response.write"Accept extra corporeal organ. "%>
					<%If objRS("AcceptExtendedKP")="1" then response.write"Accept extended donor. "%>
					<%If objRS("AcceptEnbloc")="1" then response.write"Accept an enbloc renal transplant. "%>
					<%If objRS("AcceptNoRiskDonor")="1" then response.write"Accept only donor with no known risk. "%>
					<%If objRS("AcceptCardiacDeath")="1" then response.write"Accept a donor after cardiac death. "%>
					<% If Len(objRS("MaxHLAMismatchABDR"))>0 or Len(objRS("MaxHLAMismatchAB"))>0 or Len(objRS("MaxHLAMismatchADR"))>0 or Len(objRS("MaxHLAMismatchBDR"))>0 or Len(objRS("MaxHLAMismatchA"))>0 or Len(objRS("MaxHLAMismatchB"))>0 or Len(objRS("MaxHLAMismatchDR"))>0 Then%>
						Accept the maximum number
						<% If Len(objRS("MaxHLAMismatchABDR"))>0 then response.write ", "&objRS("MaxHLAMismatchABDR")&" of HLA ABDR mismatches"%>
						<% If Len(objRS("MaxHLAMismatchAB"))>0 then response.write ", "&objRS("MaxHLAMismatchAB")&" of HLA AB mismatches"%>
						<% If Len(objRS("MaxHLAMismatchADR"))>0 then response.write ", "&objRS("MaxHLAMismatchADR")&" of HLA ADR mismatches"%>
						<% If Len(objRS("MaxHLAMismatchBDR"))>0 then response.write ", "&objRS("MaxHLAMismatchBDR")&" of HLA BDR mismatches"%>
						<% If Len(objRS("MaxHLAMismatchA"))>0 then response.write ", "&objRS("MaxHLAMismatchA")&" of HLA A mismatches"%>
						<% If Len(objRS("MaxHLAMismatchB"))>0 then response.write ", "&objRS("MaxHLAMismatchB")&" of HLA B mismatches"%>
						<% If Len(objRS("MaxHLAMismatchDR"))>0 then response.write ", "&objRS("MaxHLAMismatchDR")&" of HLA DR mismatches"%>.
					<%end If%>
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
						<td><font size=+1><%=objRS1("PriorityNumber")&" "&objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") "&"Home:"&objRS1("HomePhone")&" Work:"&objRS1("WorkPhone")&" Other:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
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
	End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
