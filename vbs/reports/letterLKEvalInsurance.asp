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
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim oConn
					Dim objParm1
					Dim strValues
					Dim strSQL
					Dim objCmd
					Dim strSQL1
					Dim oRS2
					Dim oRS3
					Dim objParm
					Dim objParm2
					Dim icounter
					Dim adCmdText
					Dim oRS1
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim RSUser
					Dim objRSNC
					Dim objRSNC2
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set RSUser =  Server.CreateObject("ADODB.Recordset")
					RSUser.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for insurance screen
' *******************************************************************************************************
					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qInsuranceForm"
					objCmd.CommandType = adCmdStoredProc

					objParm1.Name = "inID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("inID")
					objCmd.Parameters.Append objParm1

					Set objRS = objCmd.Execute



					If not objRS.EOF then

					Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				    objRSNC.Open "Select * from qNurseEmail where PatientID ="&objRS("PatientID")&" and Organ='Liver' order by ReferralDate desc ", Oconn, 1, 3


                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "LetterPatient"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = objRSNC("ReferralID")


					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					Set objRSNC2 =  Server.CreateObject("ADODB.Recordset")
				    objRSNC2.Open "Select * from qNurseEmail where PatientID ="&objRS("PatientID")&" and Organ<>'Liver' order by ReferralDate desc ", Oconn, 1, 3


                    %>

						 <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>

						</tr>
						<tr><td colspan="2"><font size=+3>CONFIDENTIAL</font>
										<br><font size=+2>TRANSPLANT SERVICES
										<br>1959 NE Pacific Street, Box 356175
										<br>Seattle, WA 98195</font></td>

						</tr>
						</table>

					<hr size=5 color=black>
						<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>

						<br><br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td ><font size=+1>To:</td>
							<td> <br><%=objRS("CaseManager")%></td>
							<td ><font size=+1>From: </td>
							<td><br><%=RSUser("EmployFName")&" "&RSUser("EmployLName") %>/Financial Counseling Office</td>
						</tr>
						<tr><td ><font size=+1><br>Organization: </td>
							<td> <br><br><%=objRS("GroupName")%>/<%=objRS("NetworkName")%></td>
							<td ><font size=+1><br>Phone: </td>
							<td> <br><br><%=RSUser("Phone") %></td>

						</tr>
						<tr>
							<td><font size=+1><br>Phone:</td>
							<td> <br><br><%=objRS("AuthPhone")%></td>
							<td><font size=+1><br>Fax: </td>
							<td> <br><br><%=RSUser("Fax") %></td>

						</tr>
						<tr>
							<td><font size=+1><br>Fax: </td>
							<td> <br><br><%=objRS("Fax")%></td>

							<td width="20%"><font size=+1><br>Email:  </td>
							<td width="30%"> <br><br><%=RSUser("Email") %></td>

						</tr>
						<tr><td width="20%"><font size=+1><br>Date: </td>
							<td width="30%"><br> <%=Date%></td>

							<td colspan="2"><font size=+1><br>Pages: 2
														<br>(including this cover page)</td>
						</tr>
						</table>

					<br><br><br>
					Comments:<br>
					<hr>
					<br><br>
					<hr>
					<br><br>
					<hr>

					<br>
					<br>
					<table border=1 ID="Table6">
					<tr><td>
					<font size=-2>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not
						the intended recipient you are hereby notified that any disclosure, copying or distribution od this information is STRICTLY prohibited. If you have received this facsimile commuication
						in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile.
						<br><br><b>To the extent that</b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances
						that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.
						In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except aith specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child
						to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom
						the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose.
					</td></tr>

					</table>



						<br><p style="page-break-before: always">

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>

						</tr>
						</table>
						<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="65%">Date: <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></td>
							<td width="35%"></td>
						</tr>
						<tr><td > <br /><br /></td>
							<td ><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Financial Counseling Office<o:p></o:p></span></b></td>
						</tr>
						<tr><td >Payor Name: <%=objRS("GroupName")%></td>
							<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Liver Transplant Program<o:p></o:p></span></b></td>
						</tr>


						<tr><td >Network: <%=objRS("NetworkName")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>

						<tr>
							<td>Policy: <%=objRS("PolicyID")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>1959 NE Pacific Street</span></td>
						</tr>
						<tr>
							<td></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175</span></td>
						</tr>
						<tr>
							<td>Attention: <%=objRS("CaseManager")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr>
							<td>Phone: <%=objRS("AuthPhone")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: <%=RSUser("Phone") %></span></td>
						</tr>
						<tr>
							<td>Fax: <%=objRS("Fax")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Fax: 206-598-6179</span></td>
						</tr>
						<tr><td ><br></td>
							<td></td>
						</tr>
						<tr>
							<td>RE: <%=objRS("FirstName")&" "& objRS("MiddleName")&" "& objRS("LastName")%></td>
							<td></td>
						</tr>

						<tr>
							<td>DOB: <%=objRS("DOB")%></td>
							<td></td>
						</tr>

						</table>

						<br>To Whom It May Concern:
						<br>
						<br>I would like to request authorization for an initial consult and 3-day outpatient work-up evaluation, including social work and nutrition assessments, in consideration of multi-organ liver-kidney transplantation for <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>, a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%>
						diagnosed with end stage liver disease with <%=Lcase(Right(objRSNC("PrimDx"),Len(objRSNC("PrimDx"))-6))&" "&objRSNC("PrimDxSpecify")%><%if Len(objRSNC("SecDx"))>0 then response.write " secondary to "& Lcase(Right(objRSNC("SecDx"),Len(objRSNC("SecDx"))-6))&" "&objRSNC("SecDxSpecify")%>, and with end stage renal disease secondary to <%=Lcase(Right(objRSNC2("KPrimDx"),Len(objRSNC2("KPrimDx"))-6))&" "&objRSNC2("KPrimDxSpecify")%>.
						<br />
						<br />
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
					        <tr>
					            <td width="25%">The following tests will be conducted:</td>
					            <td width="30%"></td>
					            <td width="25%">Lab Procedures:</td>
					            <td width="20%"></td>
					        </tr>
					        <tr>
					            <td>Chest X-Ray</td>
					            <td>71046</td>
					            <td>EtOH Screening</td>
					            <td>82055</td>
					        </tr>
					        <tr>
					            <td>Abd & Pelvis CT/CTA</td>
					            <td>74160/74170/74175/74176/74177</td>
					            <td>URN/Drug Screening</td>
					            <td>80101</td>
					        </tr>
					        <tr>
					            <td>OR Abdominal MRI</td>
					            <td>74181</td>
					            <td>Comp Metabolic</td>
					            <td>80053</td>
					        </tr>
					        <tr>
					            <td>Chest CT</td>
					            <td>71555</td>
					            <td>Hepatic Function</td>
					            <td>80076</td>
					        </tr>
					        <tr>
					            <td colspan="2">(with and without contrast)</td>

					            <td>Acute Hepatitis</td>
					            <td>80074</td>
					        </tr>
					        <tr>
					            <td>Cardiac Stress Test</td>
					            <td>93015/93016/93017/93018/78452/A9502</td>
					            <td>Renal Function</td>
					            <td>80069</td>
					        </tr>
					        <tr>
					            <td>Dietary Evaluation</td>
					            <td>99214/97802</td>
					            <td>Lipid</td>
					            <td>80061</td>
					        </tr>
					        <tr>
					            <td>ABG</td>
					            <td>82803</td>
					            <td>TB Testing</td>
					            <td>86480/86481/86580</td>
					        </tr>
					        <tr>
					            <td>ECG/EKG</td>
					            <td>93005/93010</td>
					            <td>EBV</td>
					            <td>86664</td>
					        </tr>
					        <tr>
					            <td>Echocardiogram</td>
					            <td>93320</td>
					            <td>ABO Typing</td>
					            <td>86900</td>
					        </tr>
					        <tr>
					            <td>Echocardiogram TTE</td>
					            <td>93306</td>
					            <td>Antigen Screen</td>
					            <td>86904</td>
					        </tr>
					        <tr>
					            <td>Stress Echocardiogram TME</td>
					            <td>93350</td>
					            <td>Rh</td>
					            <td>86906</td>
					        </tr>
					        <tr>
					            <td>NucMed </td>
					            <td>78452/A9502/93017</td>
					            <td>HIV</td>
					            <td>87389</td>
					        </tr>
					         <tr>
					            <td>MRI Abd.</td>
					            <td>74183/74182</td>
					            <td>Zostavax Vaccine Injection</td>
					            <td>90736</td>
					        </tr>
					        <tr>
					            <td>Complete Abd. U/S</td>
					            <td>76700</td>
					            <td>Psychiatric Evaluation</td>
					            <td>90791/90792</td>
					        </tr>
						  <%If objRS("Gender") = "F" Then%>
					        <tr>
					            <td>Pap Smear</td>
					            <td>88141/88164</td>
					            <td>Transvaginal Ultrasound</td>
					            <td>76856</td>
					        </tr>
					      <%End If%>
						</table>

						<br>Pre-transplant evaluation will be assessed to determine whether or not there are any contraindications to liver-kidney transplantation.
						Dr. <%=objRS2("ReferrerFName")&" "& objRS2("ReferrerLName")%> first referred <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC)
						for possible transplantation on <%=objRS2("ReferralDate") %>.
						<br>
						<br />Please do not hesitate to contact me if any questions arise. Thank you very much for your prompt attention to <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s case.

						<br>
						<br>Sincerely,
						<br>
						<br />
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
					        <tr>
					            <td width="50%">Scott W. Biggins, MD
						<br />Director, Liver Care Line
						<br />Chief, Hepatology
						<br />University of Washington Medical Center
						<br />1959 NE Pacific Street, Box 356175
						<br />Seattle, WA 98195-6175<br /></td>
					            <td width="50%">Nicolae Leca, M.D.
						<br />Medical Director, Kidney-Pancreas Transplant Program
						<br />University of Washington Medical Center
						<br />1959 NE Pacific Street, Box 356175
						<br />Seattle, WA 98195-6175</td>

					        </tr>
					       </table>
						<br>

						<br>
						<br />cc: <%=objRSNC("EmployFName")&" "& objRSNC("EmployLName")%>, <%=objRSNC("Prefixe") %>
						<br />cc: UWMC Financial Services




				<%
				    objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing



				objRSNC.Close
				Set objRSNC = Nothing


				objRSNC2.Close
				Set objRSNC2 = Nothing

				End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objCmd = Nothing

					RSUser.Close
					Set RSUser = Nothing


					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
