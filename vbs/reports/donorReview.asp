<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="75" bottommargin="150" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objParm2
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objCmd3
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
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



' *******************************************************************************************************
' * Step1: Display the referral report for donor
' *******************************************************************************************************

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.form("txtRefID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "reportDonorRecipient"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "DonorID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")
							objCmd1.Parameters.Append objParm1

							objParm2.Name = "RecipientID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.Form("txtRecipientID")
							objCmd1.Parameters.Append objParm2

							Set objRS1 = objCmd1.Execute%>

		

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td colspan="2"><font face="Arial Black" color="#191995" >Donor Data for Review</font></td>
						<td></td>
						<td></td>
						<td></td>
						<td>Date</td>
					</tr>
					<tr><td ></td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td><input type=text size=10  value="<%=Date()%>"></td>
					</tr>
					<tr><td colspan="2">Donor Last Name</td>
						<td colspan="2">Donor First Name</td>
						<td colspan="2">Donor ID</td>

					</tr>
					<tr><td colspan="2"><input type=text size=20  value="<%=objRS("LastName")%>" id=text1 name=text1></td>
						<td colspan="2"><input type=text size=20  value="<%=objRS("FirstName")%>" id=text2 name=text2></td>
						<td colspan="2"><input type=text size=20  value="<%=objRS("HospitalNum")%>" id=text3 name=text3></td>

					</tr>

					<tr><td >DOB</td>
						<td>Donor ABO</td>
						<td>Rh</td>
						<td>Height</td>
						<td>Weight</td>
						<td>BMI</td>
					</tr>
					<tr><td><input type=text size=10  value="<%=objRS("DOB")%>" id=text4 name=text4></td>
						<td><input type=text size=10  value="<%=objRS("ABO")%>" id=text5 name=text5></td>
						<td><input type=text size=10  value="<%=objRS("Rh")%>" id=text6 name=text6></td>
						<td><input type=text size=10  value="<%=objRS("ftHeight")&"ft. "&objRS("inHeight")&"in."%>" id=text7 name=text7></td>
						<td><input type=text size=10  value="<%=objRS("lbsWeight")&"lbs."%>" id=text8 name=text8></td>
						<td><input type=text size=10  value="<%If Len(objRS("BMI"))>0 then Response.write Round(objRS("BMI"),1)%>" id=text9 name=text9></td>
					</tr>
					<tr><td colspan="6">Relationship to Recipient</td>
					</tr>
					<tr><td colspan="6"><input type=text size=20  value="<%=objRS1("ReUnrelated")&" "&objRS1("Specify")%>" id=text10 name=text10></td>
					</tr>
					<tr><td colspan="2">Recipient Last Name</td>
						<td colspan="2">Recipient First Name</td>
						<td colspan="2">Recipient ID</td>

					</tr>
					<tr><td colspan="2"><input type=text size=20  value="<%=objRS1("LastName")%>" id=text1 name=text1></td>
						<td colspan="2"><input type=text size=20  value="<%=objRS1("FirstName")%>" id=text2 name=text2></td>
						<td colspan="2"><input type=text size=20  value="<%=objRS1("HospitalNum")%>" id=text3 name=text3></td>

					</tr>
					<tr><td colspan="3">ESRD</td>
						<td>Previous Tx</td>
						<td></td>
						<td>Recipient ABO</td>
					</tr>
					<tr><td colspan="3"><input type=text size=45  value="<%=objRS1("KPrimDx")&" "&objRS1("KPrimDxSpecify")%>" id=text1 name=text1></td>
						<td><input type=text size=10  value="<%=objRS1("PreviousTx")%>" id=text1 name=text1></td>
						<td></td>
						<td><input type=text size=10  value="<%=objRS1("ABO")%>" id=text1 name=text1></td>
					</tr>
					<tr><td >BP #1</td>
						<td>BP #2</td>
						<td>BP #3</td>
						<td>24hr BP</td>
						<td></td>
						<td></td>
					</tr>
					<tr><td><input type=text size=10  value="<%=objRS("BPSystolic")&"/"&objRS("BPDiastolic")%>" id=text4 name=text4></td>
						<td><input type=text size=10  value="" id=text5 name=text5></td>
						<td><input type=text size=10  value="" id=text6 name=text6></td>
						<td><input type=text size=10  value="" id=text7 name=text7></td>
						<td></td>
						<td></td>
					</tr>
					<tr><td>CrCl #1</td>
						<td>24hr Protein #1</td>
						<td>CrCl #2</td>
						<td>24hr Protein #2</td>
						<td>Iothalamate</td>
						<td></td>
					</tr>
				<%Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open "Select * From DonorLab Where ReferralID="&Request.form("txtRefID")&" and CrClear is Not Null order by LabDate asc" , oConn, 1, 3%>
				<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select * From DonorLab Where ReferralID="&Request.form("txtRefID")&" and UrineProtein is Not Null order by LabDate asc" , oConn, 1, 3%>
				<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open "Select * From DonorLab Where ReferralID="&Request.form("txtRefID")&" and Iotha is Not Null order by LabDate asc" , oConn, 1, 3%>


					<tr><td><input type=text size=10  value="<% If Not objRS4.EOF then response.write objRS4("CrClear")%>" id=text4 name=text4></td>
						<td><input type=text size=10  value="<%If Not objRS2.EOF then response.write objRS2("UrineProtein")%>" id=text5 name=text5></td>
						<%If Not objRS4.EOF then response.write objRS4.MoveNext%>
						<td><input type=text size=10  value="<%If Not objRS4.EOF then response.write objRS4("CrClear")%>" id=text6 name=text6></td>
						<%If Not objRS2.EOF then response.write objRS2.MoveNext%>
						<td><input type=text size=10  value="<%If Not objRS2.EOF then response.write objRS2("UrineProtein")%>" id=text7 name=text7></td>
						<td><input type=text size=10  value="<%If Not objRS3.EOF then response.write objRS3("Iotha")%>" id=text7 name=text7></td>
						<td></td>
					</tr>
				<%objRS4.Close
				Set objRS4 = Nothing
				objRS2.Close
				Set objRS2 = Nothing
				objRS3.Close
				Set objRS3 = Nothing%>


					<tr><td>Social History</td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
					</tr>
					<tr><td colspan="6"><textarea rows=2 cols=70 >smoking history: <%=objRS("Smoked")&" "&objRS("SmokingHx")%>
					</textarea></td>

					</tr>
					<tr><td>Family History</td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
					</tr>
					<tr><td colspan="6"><textarea rows=3 cols=70 > <%If objRS("FDiabetes") then Response.Write " diabetes in father's family,"%>
					<%If objRS("MDiabetes") then Response.Write " diabetes in mother's family,"%>
					<%If objRS("FCancer") then Response.Write " cancer in father's family,"%>
					<%If objRS("MCancer") then Response.Write " cancer in mother's family,"%>
					<%If objRS("FHypertension") then Response.Write " hypertension in father's family,"%>
					<%If objRS("MHypertension") then Response.Write " hypertension in mother's family,"%>
					<%If objRS("FRenal") then Response.Write " renal disease in father's family,"%>
					<%If objRS("MRenal") then Response.Write " renal disease in mother's family,"%>
					<%If objRS("FArthritis") then Response.Write " rheumatoid arthritis in father's family,"%>
					<%If objRS("MArthritis") then Response.Write " rheumatoid arthritis in mother's family,"%>
					</textarea></td>

					</tr>
					<tr><td >Medical History</td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
					</tr>
					<tr><td colspan="6">allergies: <%=objRS("Allergies")%><td>
					</tr>
					<tr><td colspan="6">past surgeries: <%=objRS("Surgeries")%></td>
					</tr>
					<tr><td colspan="6">current medications: <%=objRS("Medications")%></td>
					</tr>

					<tr><td colspan="2">HLA match</td>
						<td colspan="2">Preliminary X match</td>
						<td colspan="2">Donor Exchange</td>

					</tr>
					<tr><td colspan="2"><input type=text size=20  value="<%="A:"&objRS("HLAA1")&"-"&objRS("HLAA2")&" B:"&objRS("HLAB1")&"-"&objRS("HLAB2")&" DR:"&objRS("HLADR1")&"-"&objRS("HLADR2")%> " id=text1 name=text1></td>
						<td colspan="2"><input type=text size=20  value="<%=objRS("XMatch")%>" id=text2 name=text2></td>
						<td colspan="2"><input type=text size=20  value="<%=objRS("DonorAgree")%>" id=text3 name=text3></td>

					</tr>
					</table>

							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objParm2 = Nothing
							Set objCmd1 = Nothing	%>


				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
