<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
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
					DIm MindRS1
					DIm MindRS2
					Dim MindRS3
					Dim MindRS4
					Dim objRS2
					Dim resultDate
					Dim objCmd3
					Dim objCmd4
					Dim objCmd2
					Dim objCmd
					Dim strSQL3
					Dim objCmd1
					Dim oConn
					Dim conn_max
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
					Dim MindRS
					Dim objParm
					Dim item
					Dim sql
					Dim objParm1
					Dim objParm4
					Dim FSO
					Dim conn_mind,conn_mindh
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim adParamInput,rs,rs1,rs2,MRN,im,uag,pType,pTier,newTier,pCatg

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					'Set required variables
				    adCmdText = 1
					
					

		

' *******************************************************************************************************
' * Step1: Display the activation sheet for living liver donor
' *******************************************************************************************************

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qDonorPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", conn_max, 1, 3

			
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=+1>UWMC Living Liver Donor Medical Workup</font></td>

					</tr>

					</table>
						<hr color="#191995">
						
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1 >Patient: <b><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></b></font></td>
							<td align="right"><font size=-1><b>Living Donor Sex: </b><%If objRS("Gender")="M" then response.Write "Male"%><%If objRS("Gender")="F" then response.Write "Female"%></td>
						</tr>

						<tr>
							<td ><font size=+1>Hospital #: <b>U<%=objRS("HospitalNum")%></b></td>
							<td align="right"><font size=-1><b>Living Donor Race/Ethnicity: </b><%=objRS("Race")&", "&objRS("Ethnicity")%></td>
						</tr>
						<tr>
							<td ></td>
							<td align="right"><font size=-1><b>Living Donor Age: </b><%=objRS("RecipientAge")%> years, DOB: <%=objRS("DOB")%></td>
						</tr>
						
						
					</table>
					
						<hr color="#191995">
						
				<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from max_adm.LDLTCheckList where ReferralID =" & Request.QueryString ("Referral") &"  ",conn_max, 1, 3
                      %>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=-1>LDLT Testing Checklist</font></td>

					</tr>
					</table>
					<hr color="#191995">
					<p><u><b>BLOOD TYPING</b></u>
					<br><input type=checkbox name="txtBT_Q1" value=1 onclick="return false;" <%if objRS1("BT_Q1") then Response.Write "CHECKED"%>>ABO x2
					<br><input type=checkbox name="txtBT_Q2" value=1 onclick="return false;" <%if objRS1("BT_Q2") then Response.Write "CHECKED"%>>HLA
					<br>
					<br><u><b>BASIC BLOOD COUNTS</b></u>
					<br><input type=checkbox name="txtBBC_Q1"  value=1 onclick="return false;" <%if objRS1("BBC_Q1") then Response.Write "CHECKED"%>>CBC with platelet count and differential
					<br>
					<br><u><b>BASIC COAGULATION PARAMETERS</b></u>
					<br><input type=checkbox name="txtBCP_Q1"  value=1 onclick="return false;" <%if objRS1("BCP_Q1") then Response.Write "CHECKED"%>>PT
					<br><input type=checkbox name="txtBCP_Q2"  value=1 onclick="return false;" <%if objRS1("BCP_Q2") then Response.Write "CHECKED"%>>INR
					<br><input type=checkbox name="txtBCP_Q3"  value=1 onclick="return false;" <%if objRS1("BCP_Q3") then Response.Write "CHECKED"%>>PTT
					<br>
					<br><u><b>BASIC CHEMISTRIES</b></u>
					<br><input type=checkbox name="txtBC_Q1"  value=1 onclick="return false;" <%if objRS1("BC_Q1") then Response.Write "CHECKED"%>>Cr
					<br><input type=checkbox name="txtBC_Q2"  value=1 onclick="return false;" <%if objRS1("BC_Q2") then Response.Write "CHECKED"%>>BUN
					<br><input type=checkbox name="txtBC_Q3"  value=1 onclick="return false;" <%if objRS1("BC_Q3") then Response.Write "CHECKED"%>>Electrolytes
					<br><input type=checkbox name="txtBC_Q4"  value=1 onclick="return false;" <%if objRS1("BC_Q4") then Response.Write "CHECKED"%>>Phosphate
					<br><input type=checkbox name="txtBC_Q5"  value=1 onclick="return false;" <%if objRS1("BC_Q5") then Response.Write "CHECKED"%>>Magnesium
					<br>
					<br><u><b>HEPATIC TESTS</b></u>
					<br><input type=checkbox name="txtHT_Q1"  value=1 onclick="return false;" <%if objRS1("HT_Q1") then Response.Write "CHECKED"%> >AST
					<br><input type=checkbox name="txtHT_Q2"  value=1 onclick="return false;" <%if objRS1("HT_Q2") then Response.Write "CHECKED"%>>ALT
					<br><input type=checkbox name="txtHT_Q3"  value=1 onclick="return false;" <%if objRS1("HT_Q3") then Response.Write "CHECKED"%>>Alkaline Phosphatase
					<br><input type=checkbox name="txtHT_Q4"  value=1 onclick="return false;" <%if objRS1("HT_Q4") then Response.Write "CHECKED"%>>Albumin
					<br><input type=checkbox name="txtHT_Q5"  value=1 onclick="return false;" <%if objRS1("HT_Q5") then Response.Write "CHECKED"%>  >Total Bilirubin
					<br><input type=checkbox name="txtHT_Q6"  value=1 onclick="return false;" <%if objRS1("HT_Q6") then Response.Write "CHECKED"%>>Direct Bilirubin
					<br>
					<br><u><b>AUTOIMMUNE MARKERS</b></u>
					<br><input type=checkbox name="txtAM_Q1"  value=1 onclick="return false;" <%if objRS1("AM_Q1") then Response.Write "CHECKED"%>>ANA
					<br><input type=checkbox name="txtAM_Q2"  value=1 onclick="return false;" <%if objRS1("AM_Q2") then Response.Write "CHECKED"%> >ASMA
					<br><input type=checkbox name="txtAM_Q3"  value=1 onclick="return false;" <%if objRS1("AM_Q3") then Response.Write "CHECKED"%>>AMA
					<br><input type=checkbox name="txtAM_Q4"  value=1 onclick="return false;" <%if objRS1("AM_Q4") then Response.Write "CHECKED"%>>Anti LKM
					<br><input type=checkbox name="txtAM_Q5"  value=1 onclick="return false;" <%if objRS1("AM_Q5") then Response.Write "CHECKED"%>>Total IgG level
					<br>
					
					<br><u><b>METABOLIC, GENETIC, AND TUMOR MARKERS</b></u>
					<br><input type=checkbox name="txtMGT_Q1"  value=1 onclick="return false;" <%if objRS1("MGT_Q1") then Response.Write "CHECKED"%>>Hgb A1c
					<br><input type=checkbox name="txtMGT_Q2"  value=1 onclick="return false;" <%if objRS1("MGT_Q2") then Response.Write "CHECKED"%>>TSH
					<br><input type=checkbox name="txtMGT_Q3"  value=1 onclick="return false;" <%if objRS1("MGT_Q3") then Response.Write "CHECKED"%>>Free T4 <i>(if needed)</i>
					<br><input type=checkbox name="txtMGT_Q4"  value=1 onclick="return false;" <%if objRS1("MGT_Q4") then Response.Write "CHECKED"%>>Fasting lipid profile (cholesterol, triglycerides, HDL, LDL)
					<br><input type=checkbox name="txtMGT_Q5"  value=1 onclick="return false;" <%if objRS1("MGT_Q5") then Response.Write "CHECKED"%>>Ceruloplasmin
					<br><input type=checkbox name="txtMGT_Q6"  value=1 onclick="return false;" <%if objRS1("MGT_Q6") then Response.Write "CHECKED"%>>AFP
					<br><input type=checkbox name="txtMGT_Q7"  value=1 onclick="return false;" <%if objRS1("MGT_Q7") then Response.Write "CHECKED"%>>Alpha-1-antitrypsin phenotype
					<br><input type=checkbox name="txtMGT_Q8"  value=1 onclick="return false;" <%if objRS1("MGT_Q8") then Response.Write "CHECKED"%>>Alpha-1-antitrypsin level
					<br><input type=checkbox name="txtMGT_Q9"  value=1 onclick="return false;" <%if objRS1("MGT_Q9") then Response.Write "CHECKED"%>>Iron, TIBC and ferritin
					<br><input type=checkbox name="txtMGT_Q10"  value=1 onclick="return false;" <%if objRS1("MGT_Q10") then Response.Write "CHECKED"%>>Hemoglobin electrophoresis <i>(if needed - for those at risk for sickle cell, &alpha;-and&beta;-thalassemia traits)</i>
					<br><input type=checkbox name="txtMGT_Q11"  value=1 onclick="return false;" <%if objRS1("MGT_Q11") then Response.Write "CHECKED"%>>Reticulocyte count and peripheral blood morphology <i>(if needed, for anemic patients only)</i>
					<br>
					<br><u><b>INFECTIOUS DISEASE SCREENING</b></u>
					<br><input type=checkbox name="txtID_Q1"  value=1 onclick="return false;" <%if objRS1("ID_Q1") then Response.Write "CHECKED"%>>CMV IgG
					<br><input type=checkbox name="txtID_Q2"  value=1 onclick="return false;" <%if objRS1("ID_Q2") then Response.Write "CHECKED"%>>CMV IgM
					<br><input type=checkbox name="txtID_Q3"  value=1 onclick="return false;" <%if objRS1("ID_Q3") then Response.Write "CHECKED"%>>EBV IgG
					<br><input type=checkbox name="txtID_Q4"  value=1 onclick="return false;" <%if objRS1("ID_Q4") then Response.Write "CHECKED"%>>EBV IgM
					<br><input type=checkbox name="txtID_Q5"  value=1 onclick="return false;" <%if objRS1("ID_Q5") then Response.Write "CHECKED"%>>Hepatitis A IgG
					<br><input type=checkbox name="txtID_Q6"  value=1 onclick="return false;" <%if objRS1("ID_Q6") then Response.Write "CHECKED"%>>Hepatitis B surface antigen (HBsAg)
					<br><input type=checkbox name="txtID_Q7"  value=1 onclick="return false;" <%if objRS1("ID_Q7") then Response.Write "CHECKED"%>>Hepatitis B core antibody total (anti-HBc total)
					<br><input type=checkbox name="txtID_Q8"  value=1 onclick="return false;" <%if objRS1("ID_Q8") then Response.Write "CHECKED"%>>Hepatitis B core antibody IgM
					<br><input type=checkbox name="txtID_Q9"  value=1 onclick="return false;" <%if objRS1("ID_Q9") then Response.Write "CHECKED"%>>Hepatitis B DNA (HBV NAT) testing
					<br><input type=checkbox name="txtID_Q10"  value=1 onclick="return false;" <%if objRS1("ID_Q10") then Response.Write "CHECKED"%>>Hepatitis C antibody (HCV Ab)
					<br><input type=checkbox name="txtID_Q11"  value=1 onclick="return false;" <%if objRS1("ID_Q11") then Response.Write "CHECKED"%>>HCV ribonucleic acid (RNA) by nucleic acid test (NAT)
					<br><input type=checkbox name="txtID_Q12"  value=1 onclick="return false;" <%if objRS1("ID_Q12") then Response.Write "CHECKED"%>>HIV 1/2 antibody and HIV Antigen
					<br><input type=checkbox name="txtID_Q13"  value=1 onclick="return false;" <%if objRS1("ID_Q13") then Response.Write "CHECKED"%>>HIV RNA (HIV NAT) testing <i>(done within 14 days of surgery, if proceeding with donation)</i>
					<br><input type=checkbox name="txtID_Q14"  value=1 onclick="return false;" <%if objRS1("ID_Q14") then Response.Write "CHECKED"%>>SARS-CoV-2 nasopharyngeal PCR
					<br><input type=checkbox name="txtID_Q15"  value=1 onclick="return false;" <%if objRS1("ID_Q15") then Response.Write "CHECKED"%>>Syphilis screen 
					<br><input type=checkbox name="txtID_Q16"  value=1 onclick="return false;" <%if objRS1("ID_Q16") then Response.Write "CHECKED"%>>Human T-lymphocyte virus 1/2 (HTLV-1/2) antibody
					<br><input type=checkbox name="txtID_Q17"  value=1 onclick="return false;" <%if objRS1("ID_Q17") then Response.Write "CHECKED"%>>Herpes simplex virus 1/2 (HSV 1/2) IgG
					<br><input type=checkbox name="txtID_Q18"  value=1 onclick="return false;" <%if objRS1("ID_Q18") then Response.Write "CHECKED"%>>Varicella zoster virus (VZV) IgG
					<br><input type=checkbox name="txtID_Q19"  value=1 onclick="return false;" <%if objRS1("ID_Q19") then Response.Write "CHECKED"%>>Quantiferon Gold testing (TB screening)
					<br><input type=checkbox name="txtID_Q20"  value=1 onclick="return false;" <%if objRS1("ID_Q20") then Response.Write "CHECKED"%>>TB T spot test <i>(if needed, for indeterminate Quantiferon Gold Test)</i>
					<br><input type=checkbox name="txtID_Q21"  value=1 onclick="return false;" <%if objRS1("ID_Q21") then Response.Write "CHECKED"%>>Toxoplasma gondii IgG
					<br><input type=checkbox name="txtID_Q22"  value=1 onclick="return false;" <%if objRS1("ID_Q22") then Response.Write "CHECKED"%>>West Nile Virus NAT
					<br><input type=checkbox name="txtID_Q23"  value=1 onclick="return false;" <%if objRS1("ID_Q23") then Response.Write "CHECKED"%>>Measles (Rubeola) Ab
					<br><input type=checkbox name="txtID_Q24"  value=1 onclick="return false;" <%if objRS1("ID_Q24") then Response.Write "CHECKED"%>>Mumps Ab
					<br><input type=checkbox name="txtID_Q25"  value=1 onclick="return false;" <%if objRS1("ID_Q25") then Response.Write "CHECKED"%>>Rubella Ab
					<br>
					
					<br><u><b>HYPERCOAGULABLE WORKUP</b></u>
					<br><input type=checkbox name="txtHW_Q1"  value=1 onclick="return false;" <%if objRS1("HW_Q1") then Response.Write "CHECKED"%>>Protein C deficiency
					<br><input type=checkbox name="txtHW_Q2"  value=1 onclick="return false;" <%if objRS1("HW_Q2") then Response.Write "CHECKED"%>>Protein S deficiency
					<br><input type=checkbox name="txtHW_Q3"  value=1 onclick="return false;" <%if objRS1("HW_Q3") then Response.Write "CHECKED"%>>Anti-thrombin III level
					<br><input type=checkbox name="txtHW_Q4"  value=1 onclick="return false;" <%if objRS1("HW_Q4") then Response.Write "CHECKED"%>>Factor VIII level
					<br><input type=checkbox name="txtHW_Q5"  value=1 onclick="return false;" <%if objRS1("HW_Q5") then Response.Write "CHECKED"%>>Prothrombin gene mutation G20101A
					<br><input type=checkbox name="txtHW_Q6"  value=1 onclick="return false;" <%if objRS1("HW_Q6") then Response.Write "CHECKED"%>>Factor V Leiden gene mutation
					<br><input type=checkbox name="txtHW_Q7"  value=1 onclick="return false;" <%if objRS1("HW_Q7") then Response.Write "CHECKED"%>>Lupus anticoagulant panel
					<br><input type=checkbox name="txtHW_Q8"  value=1 onclick="return false;" <%if objRS1("HW_Q8") then Response.Write "CHECKED"%>>Beta 2 glycoprotein antibodies
					<br><input type=checkbox name="txtHW_Q9"  value=1 onclick="return false;" <%if objRS1("HW_Q9") then Response.Write "CHECKED"%>>Anticardiolipin antibodies
					<br>
					<br><u><b>PREGNANCY TESTING</b></u>
					<br><input type=checkbox name="txtPT_Q1"  value=1 onclick="return false;" <%if objRS1("PT_Q1") then Response.Write "CHECKED"%>>Urine HCG for all females
					<br><input type=checkbox name="txtPT_Q2"  value=1 onclick="return false;" <%if objRS1("PT_Q2") then Response.Write "CHECKED"%>>Serum HCG for all females
					<br>
					<br><u><b>URINE STUDIES</b></u>
					<br><input type=checkbox name="txtURS_Q1"  value=1 onclick="return false;" <%if objRS1("URS_Q1") then Response.Write "CHECKED"%>>Urinalysis
					<br><input type=checkbox name="txtURS_Q2"  value=1 onclick="return false;" <%if objRS1("URS_Q2") then Response.Write "CHECKED"%>>Urine toxicology screen
					<br><input type=checkbox name="txtURS_Q3"  value=1 onclick="return false;" <%if objRS1("URS_Q3") then Response.Write "CHECKED"%>>24 hour urine for copper <i>(if needed)</i>
					<br>
					<br><u><b>AGE APPROPRIATE CANCER SCREENING</b></u>
					<br>&emsp;&emsp;<u>Cervical cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q1"  value=1 onclick="return false;" <%if objRS1("CAN_Q1") then Response.Write "CHECKED"%>>Females 21-29: Pap testing every 3 years. HPV is performed for any adnormal Pap result
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q2"  value=1 onclick="return false;" <%if objRS1("CAN_Q2") then Response.Write "CHECKED"%>>Females >=30 years-old: Pap test and HPV testing every 5 years
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q3"  value=1 onclick="return false;" <%if objRS1("CAN_Q3") then Response.Write "CHECKED"%>>Hysterectomized donor candidates will forego this testing if there was an absence of malignancy
					<br>
					<br>&emsp;&emsp;<u>Breast cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q4"  value=1 onclick="return false;" <%if objRS1("CAN_Q4") then Response.Write "CHECKED"%>>Females 40-45: Donors will be given a choice to undergo breast cancer screening with mammogram
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q5"  value=1 onclick="return false;" <%if objRS1("CAN_Q5") then Response.Write "CHECKED"%>>Females >=45 years-old: Mammogram annually
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q6"  value=1 onclick="return false;" <%if objRS1("CAN_Q6") then Response.Write "CHECKED"%>>If there is a strong family history or genetic tendency for breast cancer, we will discuss <br>&emsp;&emsp; the need for more thorough screening with their primary care physician
                    <br>
                    <br>&emsp;&emsp;<u>Prostate cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q7"  value=1 onclick="return false;" <%if objRS1("CAN_Q7") then Response.Write "CHECKED"%>>PSA for males >=55 years of age
					<br>
                    <br>&emsp;&emsp;<u>Colon cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q8"  value=1 onclick="return false;" <%if objRS1("CAN_Q8") then Response.Write "CHECKED"%>>Ideally, colonoscopy for all donor candidates >=45 years of age. However, if this requirement,<br>&emsp;&emsp;  places undue burden on the donor, this can be deferred until age 50 based on <i>US Preventive Services Task Force</i> recommendations
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q9"  value=1 onclick="return false;" <%if objRS1("CAN_Q9") then Response.Write "CHECKED"%>>If strong family history, screening may be considered at an earlier age
					<br>
                    <br>&emsp;&emsp;<u>Lung cancer screening</u>
                    <br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q10"  value=1 onclick="return false;" <%if objRS1("CAN_Q10") then Response.Write "CHECKED"%>>Chest X-Ray for all donor candidates
                    <br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q11"  value=1 onclick="return false;" <%if objRS1("CAN_Q11") then Response.Write "CHECKED"%>>If >=55 years-old with a significant smoking history (>30 pack years): Low-dose CT chest for early <br>&emsp;&emsp; lung cancer screening is required. 
					<br>
					
					<br><u><b>CARDIAC RISK ASSESSMENT</b></u>
					<br><input type=checkbox name="txtCR_Q1"  value=1 onclick="return false;" <%if objRS1("CR_Q1") then Response.Write "CHECKED"%>>EKG
					<br><input type=checkbox name="txtCR_Q2"  value=1 onclick="return false;" <%if objRS1("CR_Q2") then Response.Write "CHECKED"%>>Transthoracic echocardiogram
					<br><input type=checkbox name="txtCR_Q3"  value=1 onclick="return false;" <%if objRS1("CR_Q3") then Response.Write "CHECKED"%>>Cardiac stress test if >=50 years old
					<br>
					<br><u><b>PULMONARY/CHEST ASSESSMENT</b></u>
					<br><input type=checkbox name="txtPC_Q1"  value=1 onclick="return false;" <%if objRS1("PC_Q1") then Response.Write "CHECKED"%>>Chest X-ray
					<br><input type=checkbox name="txtPC_Q2"  value=1 onclick="return false;" <%if objRS1("PC_Q2") then Response.Write "CHECKED"%>>Pulmonary function tests for smokers (current and past)
					<br>
					<br><u><b>LIVER BIOPSY (if indicated)</b></u>
					<br><input type=checkbox name="txtLB_Q1"  value=1 onclick="return false;" <%if objRS1("LB_Q1") then Response.Write "CHECKED"%>>Liver biopsy will be strongly considered in the following clinical situations:
					<br>&emsp;&emsp; - Hepatic steatosis based on MRI
					<br>&emsp;&emsp; - Age >=50 years-old
					<br>&emsp;&emsp; - Presence of metabolic risk factors associated with fatty liver disease
					<br>&emsp;&emsp; - Abnormalities in,
					<br>&emsp;&emsp;&emsp;&emsp;a. Liver tests
					<br>&emsp;&emsp;&emsp;&emsp;b. Autoimmune panel (ASMA, ANA, anti-LKM, ANA) 
					<br>&emsp;&emsp; - HB core Ab+ donors
					<br>&emsp;&emsp; - HCV Ab+/HCV RNA donors 
					<br>&emsp;&emsp; - If the intended recipient is a first-degree relative with the following liver disease: 
					<br>&emsp;&emsp;&emsp;&emsp;a. Autoimmune-based disease: PSC, PBC, AIH, Overlap
					<br>&emsp;&emsp;&emsp;&emsp;b. Alagille's syndrome
					<br>&emsp;&emsp;&emsp;&emsp;c. Wilson disease
					<br>&emsp;&emsp;&emsp;&emsp;d. Hereditary hemochromatosis
					<br>
					<br><u><b>HEPATIC IMAGING</b></u>
					<br><input type=checkbox name="txtHI_Q1"   value=1 onclick="return false;" <%if objRS1("HI_Q1") then Response.Write "CHECKED"%>>CT Scan
					<br><input type=checkbox name="txtHI_Q2"  value=1 onclick="return false;" <%if objRS1("HI_Q2") then Response.Write "CHECKED"%>>MRI/MRCP
					<br>
					<br><u><b>CONSULTATIONS</b></u>
					<br><input type=checkbox name="txtCO_Q1"  value=1 onclick="return false;" <%if objRS1("CO_Q1") then Response.Write "CHECKED"%>>Transplant Surgery
					<br><input type=checkbox name="txtCO_Q2"  value=1 onclick="return false;" <%if objRS1("CO_Q2") then Response.Write "CHECKED"%>>Hepatology
					<br><input type=checkbox name="txtCO_Q3"  value=1 onclick="return false;" <%if objRS1("CO_Q3") then Response.Write "CHECKED"%>>IDA
					<br><input type=checkbox name="txtCO_Q4"  value=1 onclick="return false;" <%if objRS1("CO_Q4") then Response.Write "CHECKED"%>>Social Work
					<br><input type=checkbox name="txtCO_Q5"  value=1 onclick="return false;" <%if objRS1("CO_Q5") then Response.Write "CHECKED"%>>Dietitian
					<br><input type=checkbox name="txtCO_Q6"  value=1 onclick="return false;" <%if objRS1("CO_Q6") then Response.Write "CHECKED"%> >Pharmacy
					<br><input type=checkbox name="txtCO_Q7"  value=1 onclick="return false;" <%if objRS1("CO_Q7") then Response.Write "CHECKED"%>>Transplant ID
					<br><input type=checkbox name="txtCO_Q8"  value=1 onclick="return false;" <%if objRS1("CO_Q8") then Response.Write "CHECKED"%>>Transplant Psychiatry (all non-directed donors)
					<br>
					<br><u><b>CONSENTS</b></u>
					<br><input type=checkbox name="txtCON_Q1"  value=1 onclick="return false;" <%if objRS1("CON_Q1") then Response.Write "CHECKED"%>>Patient Acknowledgment Form for Medical/Surgical Evaluation as Living Liver Donor
					<br><input type=checkbox name="txtCON_Q2"  value=1 onclick="return false;" <%if objRS1("CON_Q2") then Response.Write "CHECKED"%>>UWMC Selection Criteria for Living Liver Donors
					<br><input type=checkbox name="txtCON_Q3"  value=1 onclick="return false;" <%if objRS1("CON_Q3") then Response.Write "CHECKED"%>>U.S. Public Health Service (PHS) Increased Risk Questionnaire/Consent
					<br><input type=checkbox name="txtCON_Q4"  value=1 onclick="return false;" <%if objRS1("CON_Q4") then Response.Write "CHECKED"%>>Patient authorization to disclose, release, or obtain protected health information
					<br >
					
					<%
                            
				        objRS1.Close
				        Set objRS1 = Nothing
				        
					objRS.Close
					Set objRS = Nothing
					
										
					conn_max.Close
					Set conn_max = Nothing
					
					%>
					</p>
	</body>
</html>