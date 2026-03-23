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
					Dim adParamInput,rs

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")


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
					oRS1.Open "Select * from qHeartSummary Where (PatientID =" & objRS("PatientID")&") order by ReferralDate desc ", oConn, 1, 3

                    Set objRS2 = Server.CreateObject("ADODB.recordset")
					objRS2.Open "Select * from qPhysicians where PatientID ="&objRS("PatientID")&"  and Referring = '1' ", Oconn, 1, 3
					If objRS2.EOF Then
						Response.Write "<H3>You must first assign a referring provider on the Providers screen.</H3>"
						Response.End
					End If
                    Set rs = oConn.Execute("SELECT p.PrimDx,p.PrimDxSpecify from WorkupHeart w,PreTxHeartClinical p" & _
					" WHERE w.PatientID = " & objRS("PatientID") & " AND w.Status != 'Inactive' AND w.PatientID = p.PatientID" & _
					" ORDER BY w.ReferralDate desc")
                    %>

						<p>

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>

						</tr>
						</table>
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
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Heart Transplant Program<o:p></o:p></span></b></td>
						</tr>


						<tr><td >Network: <%=objRS("NetworkName")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>

						<tr>
							<td>Policy: <%=objRS("PolicyID")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>1959 NE Pacific Street</span></td>
						</tr>
						<tr>
							<td></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356142</span></td>
						</tr>
						<tr>
							<td>Attention: <%=objRS("CaseManager")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Seattle, WA 98195-6142</span></td>
						</tr>
						<tr>
							<td>Phone: <%=objRS("AuthPhone")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5084</span></td>
						</tr>
						<tr>
							<td>Fax: <%=objRS("Fax")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Fax: (206)598-6179</span></td>
						</tr>
						<tr><td ><br></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Att: Jessica Akraba</span></td>
						</tr>
						<tr>
							<td>RE: <%=objRS("FirstName")&" "& objRS("MiddleName")&" "& objRS("LastName")%></td>
							<td></td>
						</tr>
						<tr>
							<td>DOB: <%=objRS("DOB")%></td>
							<td></td>
						</tr>
						<%If Not rs.EOF Then%>
							<tr>
							<td>Dx: <%=rs("PrimDx")%>&nbsp;<%=rs("PrimDxSpecify")%></td>
							<td></td>
							</tr>
						<%End If%>
						</table>
						<form action="LetterInsurance.asp?inID=<%=Request.QueryString("inID")%>" method=post name=frmDisplay ID="Form2">
						<input type="hidden" name="Action" value="Update" >

						<span style='font-size:9.0pt;font-family:"Arial"'>
						<br>To Whom It May Concern:
						<br>
						<br>I would like to request authorization for an initial consult and outpatient work-up evaluation, including social work and nutrition assessments, in consideration of advance heart failure therapies for <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>, a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%>
						diagnosed with end stage heart failure with secondary to <%=Lcase(oRS1("PrimDx"))%><%If Len(oRS1("PrimDxSpecify"))>0 Then Response.Write " "&Lcase(oRS1("PrimDxSpecify"))%>.
						<br />
						<br />Please refer to the below table for the necessary tests and procedures to conduct the pre-transplant evaluation.<br><br>
						<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>
						<TR><TD><b>Labs - Blood</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Comprehensive Metabolic Panel</TD><TD>80053</TD></TR>
						<TR><TD>Lipid Panel</TD><TD>80061</TD></TR>
						<TR><TD>Amylase</TD><TD>82150</TD></TR>
						<TR><TD>ANA Group (pattern, titer, Acen)</TD><TD>86038, 86039, 86225, 86235</TD></TR>
						<TR><TD>B Type Natriuretic Peptide</TD><TD>83880</TD></TR>
						<TR><TD>CBC with Differential</TD><TD>85007, 85027</TD></TR>
						<TR><TD>Creatinine Kinase, Total Activity</TD><TD>82550, 82552</TD></TR>
						<TR><TD>CRP, High Sensitivity</TD><TD>86140</TD></TR>
						<TR><TD>Vitamin D (25 Hydroxy)</TD><TD>82306</TD></TR>
						<TR><TD>Ferritin</TD><TD>82728</TD></TR>
						<TR><TD>Gamma Glutamyl Transferase</TD><TD>82977</TD></TR>
						<TR><TD>Hemoglobin A1c</TD><TD>83036</TD></TR>
						<TR><TD>Iron Binding Capacity/Total Iron</TD><TD>83540, 83550</TD></TR>
						<TR><TD>Lactate Dehydrogenase</TD><TD>83615</TD></TR>
						<TR><TD>Lipase</TD><TD>83690</TD></TR>
						<TR><TD>Magnesium</TD><TD>83735</TD></TR>
						<TR><TD>Phosphate</TD><TD>84100</TD></TR>
						<TR><TD>Transthyretin (Pre-Albumin)</TD><TD>84134</TD></TR>
						<TR><TD>Protein Electrophoresis, Reflex PNL</TD><TD>84155, 84165</TD></TR>
						<TR><TD>Rheumatoid Factor</TD><TD>86431</TD></TR>
						<TR><TD>Sedimentation Rate</TD><TD>85652</TD></TR>
						<TR><TD>T3</TD><TD>84479</TD></TR>
						<TR><TD>T3 (Free)</TD><TD>84481</TD></TR>
						<TR><TD>T4, Thyroxine</TD><TD>84436</TD></TR>
						<TR><TD>T4 (Free)</TD><TD>84439</TD></TR>
						<TR><TD>Thyroid Stimulating Hormone (TSH)</TD><TD>84443</TD></TR>
						<TR><TD>Uric Acid, Serum</TD><TD>84550</TD></TR>
						<TR><TD>Quantiferon TB Test</TD><TD>86480</TD></TR>
						<TR><TD>Prostate Specific Antigen (males)</TD><TD>84153</TD></TR>
						<TR><TD><b>Labs - Urine</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Nicotine and Cotinine</TD><TD>80323</TD></TR>
						<TR><TD>Urinalysis</TD><TD>81001</TD></TR>
						<TR><TD>Protein Electrophoresis</TD><TD>82570, 84156, 84166</TD></TR>
						<TR><TD>Standard Drug Screen</TD><TD>G0480, G0481, G0482, G0483</TD></TR>
						<TR><TD>Urine Protein/Creatinine Ratio</TD><TD>82043, 82570</TD></TR>
						<TR><TD><b>Lab - Stool</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Occult Blood Feces (3 tests)</TD><TD>84311</TD></TR>
						<TR><TD><b>Labs - Virology</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>HIV Antigen and Antibody Screen</TD><TD>87389</TD></TR>
						<TR><TD>Herpes Type 1 & 2 Serology</TD><TD>88342</TD></TR>
						<TR><TD>CMV Antibody Screen</TD><TD>86644, 86645</TD></TR>
						<TR><TD>EBV Serology by EIA</TD><TD>86664, 86665</TD></TR>
						<TR><TD>Varicella Zoster IMM, Status</TD><TD>86787</TD></TR>
						<TR><TD>Hepatitis A, B, & C Panel</TD><TD>86704, 86706, 86708, 86803, 87340</TD></TR>
						<TR><TD>Rubeola Immune Status, Serology</TD><TD>86765</TD></TR>
						<TR><TD>Mumps Immune Status, Serology</TD><TD>86735</TD></TR>
						<TR><TD>Rubella Immune Status, Serology</TD><TD>86762</TD></TR>
						<TR><TD><b>Labs - Microbiology</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Anti-toxoplasma, IGG</TD><TD>86777, 86778</TD></TR>
						<TR><TD>Serologic Syphilis, Serum</TD><TD>86780</TD></TR>
						<TR><TD><b>Labs - Bloodworks Northwest (BWNW)</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>HLA Class I & Class II (A,B,C,DR,DQ) Typing</TD><TD>81370</TD></TR>
						<TR><TD>HLA Antibody Detection</TD><TD>86828</TD></TR>
						<TR><TD>HLA Antibody Specificity (Class I & II)</TD><TD>86832, 86833</TD></TR>
						<TR><TD><b>Labs - ABO x 2 (Drawn at 2 separate blood draws)</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Blood Type</TD><TD>86900, 86901</TD></TR>
						<TR><TD colspan=2 align=center><b>Diagnostic Studies</TD></TR>
						<TR><TD><b>Cardiac Procedures</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Right Heart Catheterization</TD><TD>93451</TD></TR>
						<TR><TD>Left Heart Catheterization</TD><TD>93452 (cath), 93454 (angiography)</TD></TR>
						<TR><TD><b>Echo Lab</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Transthoracic Echocardiogram (TTE)- Full Study</TD><TD>93306</TD></TR>
						<TR><TD><b>PFT Diagnostic Lab</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Cardiopulmonary Exercise Tolerance Test (Bicycle with oximetry)</TD><TD>94621</TD></TR>
						<TR><TD>Pulmonary Function Testing (ABG, Spirometry, Lung Volumes, DLCO and MVV)</TD><TD>94010, 94375, 94726, 82805, 85018, 94727, 94729, 94060, 94200, 36600</TD></TR>
						<TR><TD><b>Vascular Lab</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Carotid/Vertebral Artery Duplex (Cerebrovascular: Carotid/Vertebral Artery Duplex-Limited Study; Bilateral Vertebral and Subclavian Arteries)</TD><TD>93880 complete, 93882 limited</TD></TR>
						<TR><TD>Arterial Duplex Lower Extremities</TD><TD>93925</TD></TR>
						<TR><TD>Renal Artery Evaluation</TD><TD>93975</TD></TR>
						<TR><TD>Abdominal  Ultrasound (Visceral: Aortic Aneurysm Duplex/Aortic Dimensions)</TD><TD>76700 complete, 76705 limited</TD></TR>
						<TR><TD><b>ECG Services</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>12 lead ECG with interpretation</TD><TD>93000</TD></TR>
						<TR><TD><b>Radiology Services</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Chest X-ray (2 view)</TD><TD>71046</TD></TR>
						<TR><TD>DEXA Bone Density  Scan (Axial)</TD><TD>77080 (axial), 77081 (appendages)</TD></TR>
						<TR><TD>Non-contrast Chest CT Scan</TD><TD>71250</TD></TR>
						<TR><TD>Non-contrast Heat CT Scan</TD><TD>70450</TD></TR>
						<%If objRS("Gender") = "F" And Int((Date()-objRS("DOB"))/365.25) >= 40 Then%>
							<TR><TD>Mammogram</TD><TD>77065, 77066, 77067</TD></TR>
						<%End If%>
						<TR><TD colspan=2 align=center><b>Consultations</TD></TR>
						<TR><TD><b>Referrals</TD><TD><b>CPT Codes</TD></TR>
						<TR><TD>Cardiothoracic Surgery (Surgical Consult)</TD><TD></TD></TR>
						<TR><TD>GI Service (Colonoscopy)</TD><TD>45378, 45380 (if biopsies taken)</TD></TR>
						<TR><TD>Social Work (Heart Transplant Evaluation)</TD><TD>96156</TD></TR>
						<TR><TD>Nutrition Screen (Heart Transplant Education)</TD><TD>99245, 97802</TD></TR>
						<TR><TD>Oral Medicine/Dentistry (Dental Clearance)</TD><TD></TD></TR>
						<TR><TD>Infectious Disease (Serologies & Immunizations)</TD><TD>99241</TD></TR>
						<TR><TD>Advanced Heart Failure/Transplant Cardiology</TD><TD></TD></TR>
						<TR><TD>Pre-Transplant Nurse Coordinator (Heart Transplant Education)</TD><TD></TD></TR>
						<%If objRS("Gender") = "F" Then%>
							<TR><TD>OB/GYN (PAP Smear)</TD><TD>88141</TD></TR>
						<%End If%>
						</TABLE>
						<br>
						<br>Pre-transplant evaluation will be assessed to determine whether or not there are any contraindications to heart transplantation.
						Dr. <%=objRS2("FName")&" "& objRS2("LName")%> first referred <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC)
						for possible heart transplantation on <%=oRS1("ReferralDate") %>.
						<br>
						<br />Please do not hesitate to contact me if any questions arise. Thank you very much for your prompt attention to <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s case.

						<br>
						<br>Sincerely,
						<br>

						<br>
						<br><i>Heart Transplant Team</i>
						<br /><i>University of Washington Medical Center</i>
						<br />
						<br>
						<br />
						<br />cc: Sue Moore, RN
						<br />cc: UWMC Financial Services




				<%
				    objRS2.Close
					Set objRS2 = Nothing

				oRS1.Close
				Set oRS1 = Nothing


				End If

				'Close and dereference database objects

					rs.Close
					Set rs = Nothing
					objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objCmd = Nothing



					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
