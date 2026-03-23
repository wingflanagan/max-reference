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
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set RSUser =  Server.CreateObject("ADODB.Recordset")
					RSUser.Open "Select * from LungEmployees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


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



					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from PreTxLungClinical Where (PatientID =" & objRS("PatientID")&") order by ReferralID desc ", oConn, 1, 3

                    Set oRS2 = Server.CreateObject("ADODB.Recordset")
					oRS2.Open "Select * from LungCommitteeConf Where (ReferralID =" & oRS1("ReferralID")&") order by Committee desc ", oConn, 1, 3

                    Set oRS3 = Server.CreateObject("ADODB.Recordset")
					oRS3.Open "Select * from LungPFTs Where (PatientID =" & objRS("PatientID")&") order by TestDate desc ", oConn, 1, 3

                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "LetterLungPatient"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = oRS1("ReferralID")


					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
                    %>

						<p>

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>

						</tr>
						</table>
						<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">

						<tr>

							<td width="65%">Date: <%=Date%></td>
							<td width="35%"></td>
						</tr>
						<tr><td > <br /><br /></td>
							<td ><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Financial Counseling Office<o:p></o:p></span></b></td>
						</tr>
						<tr><td >Payor Name: <%=objRS("GroupName")%></td>
							<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b></td>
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
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-1444</span></td>
						</tr>
						<tr>
							<td>Fax: <%=objRS("Fax")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Fax: (206)598-6179</span></td>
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
						<form action="LetterInsurance.asp?inID=<%=Request.QueryString("inID")%>" method=post name=frmDisplay ID="Form2">
						<input type="hidden" name="Action" value="Update" >

						<span style='font-size:9.0pt;font-family:"Arial"'>
						<br>To Whom It May Concern:
						<br>
						<br>I would like to request authorization for an initial consult and outpatient work-up evaluation, including social work and nutrition assessments, in consideration of lung transplantation for <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>, a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%>
						diagnosed with <%=Lcase(oRS1("PrimDx"))&" "&oRS1("PrimDxSpecify")%>.
						<br />
						<br />The following tests will be conducted:
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
					        <tr valign="top">
					            <td width="25%"><b>Tests/Consults:</b></td>
					            <td width="30%"></td>
					            <td width="25%"></td>
					            <td width="20%"></td>
					        </tr>
					        <tr valign="top">
					            <td>Non-Contrast Chest CT</td>
					            <td>71250</td>
					            <td>CXR</td>
					            <td>71046</td>
					        </tr>

					        <tr valign="top">
					            <td>DEXA</td>
					            <td>77080, 77081, 77085, 77086</td>
					            <td>Quantified VQ Scan</td>
					            <td>78579, 78580, 78582, 78597, 78598</td>
					        </tr>

					        <tr valign="top">
					            <td>PFTs-Spine, vol, spiro, dlco</td>
					            <td>94010, 94375, 94726, 94727, 94729, 94060, 94200, 36600, 82805, 85018</td>
					            <td>6 Minute Walk</td>
					            <td>94617</td>
					        </tr>

					        <tr valign="top">
					            <td>Echo</td>
					            <td>93307</td>
					            <td>EKG</td>
					            <td>93000</td>
					        </tr>
                            <tr valign="top">
					            <td>Echocardiogram TTE</td>
					            <td>93306</td>
					            <td>MRI Abd.</td>
					            <td>74183, 74182</td>
					        </tr>
					        <tr valign="top">
					            <td>Stress Echocardiogram TME</td>
					            <td>93350</td>
					            <td>NucMed</td>
					            <td>78452, A9502, 93017</td>
					        </tr>
					        <tr valign="top">
					            <td>Esophageal Manometry</td>
					            <td>91010</td>
					            <td>Bravo Capsule Placement by EGD</td>
					            <td>91035</td>
					        </tr>
					        <%If objRS("Gender") = "F" Then%>
					        	<tr valign="top">
					            <td>PAP smear</td>
					            <td>88141</td>
					            <td>Mammogram</td>
					            <td>77065, 77066, 77067</td>
					        	</tr>
					        <%End If%>
					        <tr valign="top">
					            <td>PPD</td>
					            <td>86580</td>
					            <td>Chest PET Scan</td>
					            <td>78815</td>
					        </tr>

					        <tr valign="top">
					            <td>LE venous duplex</td>
					            <td>93970</td>
					            <td>Nutrition</td>
					            <td>99245, 97802</td>
					        </tr>

					        <tr valign="top">
					            <td>Consult Visit-Nutrition, Rehab, Surgery, Osteoporosis, Pulmonary, Hepatology, Dental</td>
					            <td>99245, 99211</td>
					            <td>Esophagram</td>
					            <td>91010</td>
					        </tr>

					        <tr valign="top">
					            <td>Stent PCI</td>
					            <td>92928</td>
					            <td>Cardiac Stress Test</td>
					            <td>93015, 93016, 93017, 93018, 78452, A9502</td>
					        </tr>
					        <tr valign="top">
					            <td>Right Heart Cath. </td>
					            <td>93451</td>
					            <td>Left Heart (either CORS or CAD)</td>
					            <td>93458</td>
					        </tr>
					       <tr valign="top">
					            <td>Right & Left Heart Cath.</td>
					            <td>93453</td>
					            <td>24hr pH</td>
					            <td>91034</td>

					        </tr>
					       <tr valign="top">
					            <td>Psychiatric Evaluation</td>
					            <td>90791/90792</td>
					            <td>Zostavax Vaccine Injection</td>
					            <td>90736</td>
					        </tr>

					        <tr valign="top">
					            <td><b>Lab Procedures:</b></td>
					            <td></td>
					            <td></td>
					            <td></td>
					        </tr>
					        <tr valign="top">
					            <td>HLA Class1</td>
					            <td>81372</td>
					            <td>HLA Class2</td>
					            <td>81375</td>
					        </tr>

					        <tr valign="top">
					            <td>HLA specific Antibody detection</td>
					            <td>86828</td>
					            <td>ABO typing</td>
					            <td>86900, 86901</td>
					        </tr>
						</table>

						<br>
						<br>Pre-transplant evaluation will be assessed to determine whether or not there are any contraindications to lung transplantation.
						Dr. <%=objRS2("ReferrerFName")&" "& objRS2("ReferrerLName")%> first referred <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC)
						for possible lung transplant on <%=objRS2("ReferralDate") %>.
						<br>
						<br />Please do not hesitate to contact me if any questions arise. Thank you very much for your prompt attention to <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s case.

						<br>
						<br>Sincerely,
						<br><img src="../images/Lease Signature.jpg">
						<br>Erika D. Lease, MD
						<br><i>Lung Transplant Team</i>
						<br><i>University of Washington Medical Center</i>
						<br>
						<br>cc: Kim Hoffman, MN, RN
						<br>cc: UW Medicine Financial Services
				<%
				    objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

				oRS1.Close
				Set oRS1 = Nothing
				oRS2.Close
				Set oRS2 = Nothing
				oRS3.Close
				Set oRS3 = Nothing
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
