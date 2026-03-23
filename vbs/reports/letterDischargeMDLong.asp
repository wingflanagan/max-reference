<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
					Dim objCmd3
					Dim oConn
					Dim objRS2
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd1
					Dim objParm
					Dim note
					Dim UserRS
					Dim objRS4
					Dim patno
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim  objRS3
					Dim strSQL3
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim RecCMV
					RecCMV=" "
					Dim DonorCMV
					DonorCMV=" "

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3
	                
	                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from qPhysicians Where PatientID="&Request.QueryString("ID")&" and PhysicianID='"&Request.Form("txtMDID")&"' ", Oconn, 1, 3
		
                    
                    adCmdText = 1
' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterTxPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					
			
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						strSQL3 = "Select CMVAb from PreTxClinical Where (ReferralID =" & objRS("ReferralID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						RecCMV=objRS3("CMVAb")
						End If
						objRS3.Close
						Set objRS3 = Nothing
						
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						strSQL3 = "Select LCMV from TxLClinical Where (TxID =" &Request.Form("txtTxID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						DonorCMV=objRS3("LCMV")
						End If
						objRS3.Close
						Set objRS3 = Nothing%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
				
	<%If Request.Form("Action") = "Update" Then			
						
						note = "<html>"
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS2("FName")&" "& objRS2("LName")&", "
						if Len(objRS2("Prefixe"))>0 then 
						note = note &objRS2("Prefixe") 
						else 
						note = note &"MD"
						End If
						If Len(objRS2("Address1"))>0 then
						note = note &"<br>"&objRS2("Address1")
						End If
						
						note = note &"<br>"&objRS2("Address2")
						note = note &"<br>"&objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")
						note = note &"<br>"
						note = note &"<br>Re: "&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br>"&objRS("HospitalNum")
						note = note &"<br>"
						note = note &"<br>Dear "&objRS2("FName")&" "& objRS2("LName")&", " 
						if Len(objRS2("Prefixe"))>0 then 
						note = note &objRS2("Prefixe") 
						else 
						note = note &"MD"
						End If
						note = note &"<br>"
					
						note = note &"<br>"
						If objRS("Gender")="M" then
						note = note &"Mr. "
						 else 
						note = note &"Ms. "
						End If
						note = note &objRS("FirstName")&" "& objRS("LastName")&" underwent "&Request.Form("txtTXType")&" transplantation on "&FormatDateTime(objRS("TxDate"),0)&" for "&Replace(Request.Form("txtDx"),vbCrLf,"<BR>")	
						
						note = note &" and is medically ready to return to you for primary care. Enclosed in this packet are a medication list, lab protocol, pathology and radiology reports, and discharge summaries."
						note = note &"<br>"
						If Len(Request.Form("txtPostOP"))>0 then 
						note = note &"<br>"&Replace(Request.Form("txtPostOP"),vbCrLf,"<BR>")&"<br>"
						End If	
						
						note = note &"<br>"
						If objRS("Gender")="M" then 
						note = note &"Mr. "
						 else 
						note = note &"Ms. "
						End If
						note = note &objRS("LastName")&"'s CMV status is Donor "
						if DonorCMV="POS" then 
						note = note &"Positive"
						End If
						if DonorCMV="NEG" then 
						note = note &"Negative"
						End IF
						note = note &" - Recipient "&RecCMV&"." 
						note = note &"<br>"
						note = note &"<br>To monitor for rejection and other potential complications, we request that laboratory values be drawn according to the enclosed schedule "
						note = note &"<b>Please have results faxed (206-598-5976) to our office.</b> <b>We will continue to monitor and change immunosuppression for the lifetime of the patient.</b> We plan to see for routine evaluation at 6 and 12 months post transplant and annually. We would appreciate any "
						note = note &"ongoing clinic/procedure reports faxed to us as well. Please do not hesitate to call us with any questions or concerns. "
						note = note &"<br>"
						note = note &"<br>At this point after transplantation, has been instructed to contact your office regarding any health care issues. Please notify us of any complications that arise. " 
						note = note &"We may request that, for serious illness, the patient be hospitalized at UWMC for adjustment of immunosuppression and/or any abdominal surgery. In emergency situations, <b>the On-Call Transplant PA or Fellow may be reached through the paging operator, 206-598-6190.</b><br><br>Also, please notify us in the event your patient develops long-term complications such as avascular necrosis or cancers; this assists us in maintaining an accurate database monitoring patient outcomes. <br><br>Patients have been instructed to notify you with a temperature of 101 or greater.  If fever persists, a work-up should include a CBC with differential, chest x-ray, urinalysis, urine culture, blood cultures and repeat liver function tests. "
						note = note &"<br>"
						note = note &"<br>We may request that serum titers for CMV and EBV be drawn and that the patient possibly return to UWMC for further evaluation, particularly if a liver biopsy is indicated to differentiate viral infections or rejection.  More serious infections may include pneumocystis pneumonia, herpes, aspergillosis, varicella, and EBV/EBV associated lymphoma.  If a source of fever were identified, we would request the patient is started on appropriate antibiotic coverage and the response monitored.  When prescribing antibiotics it is important to realize that Macrolide antibiotics interact with Tacrolimus, drastically increasing the blood levels.  It comes to our attention when we see elevated Tacrolimus levels and subsequently elevated BUN and creatinine levels. "
						note = note &"<br>"
						note = note &"<br>We would greatly appreciate your help in letting us know if there is a need for use of these antibiotics in post-transplant patients, so that adjustments of the dose of immunosuppression can be made and follow lab work more closely during this time.  Acetaminophen may be given for fever; patients are instructed to avoid other over the counter drugs without consultation.  If chicken pox develops, we would like to be notified and have the patient return to UWMC for intravenous Acyclovir and immunosuppression adjustments. "
						note = note &"<br>"
						note = note &"<br>Hypertension is an almost universal occurrence in liver transplant patient, usually due to Tacrolimus and steroids.  Diuretics and anti-hypertensives are often required."
						note = note &"<br>"
						note = note &"<br>Patients are encouraged to practice good dental hygiene, including the use of dental floss and routine dental examinations every 6 months.  As of 2007, the American Heart Association put out new guidelines for dental procedures.  Antimicrobial prophylaxis for dental procedures is now recommended only for patients at highest risk of severe consequences from endocarditis who are undergoing the highest-risk dental procedures."
						note = note &"<br>"
						note = note &"<br>We recommend the use of sunscreen when outdoors and contraindicate any tobacco use (chewing or smoking) and/or alcohol consumption."
						note = note &"<br>"
						note = note &"<br>Patients are counseled to avoid the use of NSAIDs to prevent the potential renal damage that may results due to interaction with Tacrolimus.  Normal activity is encouraged with the exclusion of activities causing trauma to the abdomen.  Transplant patients are encouraged to receive annual flu shots, but should not receive any live virus vaccines.   It is our recommendation that the pneumococcal vaccine be repeated every 5 years post transplant."
						note = note &"<br>"
						note = note &"<br>The patient has been requested to arrange an appointment with you within the next 2 weeks.  We have requested that address medication refills, lab standing orders, and follow up care at this initial clinic visit."
						note = note &"<br>"
						note = note &"<br>Again, please do not hesitate to contact us if you have any questions regarding "
						If objRS("Gender")="M" then 
						note = note &"Mr. "
						else 
						note = note &"Ms. "
						End If
						note = note &objRS("LastName")&"'s care or issues regarding liver transplantation.  I look forward to partnering with you in caring for your patient."
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Thank you for allowing us to participate in the care of this patient."
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&objRS4("Prefixe")
						note = note &"<br>Clinical Transplant Coordinator"
						note = note &"<br>Phone "&objRS4("Phone")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Cc: UMWC Medical Records (U"&objRS("HospitalNum")&")"
						note = note &"<br>"
					        Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF
						
							If objRS1("PhysicianID")<>Cint(Request.Form("txtMDID")) then

							note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if Len(objRS1("Address1"))>0 then 
							note = note &"<br>"&objRS1("Address1")
							End If
							if Len(objRS1("Address2"))>0 then 
							note = note &"<br>"&objRS1("Address2")
							End If
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
							note = note &"<br>"
							
							ENd If
							objRS1.MoveNext
							Loop
                            'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
						
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br><u>See Enclosed Medication List</u>"
						
						note = note &"<br><p style='page-break-before: always'>"
						
						
						note = note &"<br>"
						note = note &"<p>"
						
						note = note &"<br>"
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Patient Name: "&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br>"
						
						note = note &"<br><center><p><b>Liver Transplant Recipient - Follow Up Laboratory Protocol</b></center>"
						note = note &"<br>"
						note = note &"<br>Please request the lab orders to be placed under your name with a copy to our office. These laboratory results are to be <b>faxed to:</b>"
						note = note &"<br><center><p><b>(206) 598-5976, attention: "&objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&objRS4("Prefixe")&"</b></center>"
						note = note &"<br>"
						note = note &"<p>"
						note = note &"<br>Mailing address: University of Washington Medical Center"
						note = note &"<br><center><p>Attn: "&objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&objRS4("Prefixe")
										note = note &"<br>Box 356175"
										note = note &"<br>1959 NE Pacific Street"
										note = note &"<br>Seattle, WA 98195"
										note = note &"<br>Phone: "&objRS4("Phone")&"</center>"
						note = note &"<br>"
						note = note &"<br>Please order the following laboratory tests:"
						note = note &"<br>"
						note = note &"<br>Basic Chemistry Panel"
						note = note &"<br>Liver function tests (total bili, ALT, AST, Alk Phosphate, and Albumin)"
						note = note &"<br>GGT"
						note = note &"<br>PT/INR"
						note = note &"<br>CBC w/Platelets"
						note = note &"<br>Magnesium"
						note = note &"<br>Phosphate"
						note = note &"<br>Lipid Panel (3-6 months)"
						note = note &"<br>"
						If Len(Request.Form("txtImmuno"))>0 then 
						note = note &Replace(Request.Form("txtImmuno"),vbCrLf,"<BR>")
						End If
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>The following schedule is recommended if the patient progresses without complications."
						note = note &"<br>"
						note = note &"<br>3-6 months post transplant: <b>Labs:</b> Twice a month <b>Clinic visits:</b> Monthly"
						note = note &"<br>6-12 months post transplant: <b>Labs:</b> Monthly <b>Clinic visits:</b> Once every 3 months"
						note = note &"<br>>1 year: <b>Labs:</b> Once every 3 months <b>Clinic visits:</b> Once every 3 months"
						note = note &"<br>"
						note = note &"<br>Patients are asked to return to the UWMC at 6 months, 12 months, and annually post op for follow up evaluation and biopsies."
						note = note &"<br>"
						note = note &"<br>Medications:  All immunosuppressive medications will continue to be refilled by the transplant team at the UWMC, however we ask that all other medications be ordered by either the primary care physician or GI at this point in 's care. Please feel free to contact us if you have any questions or concerns regarding drug interactions or current medications. "		
				        note = note &"</p>"
				        note = note &"<br><p style='page-break-before: always'>"
				        note = note &"<br>"
						note = note &"<p>"
						
						note = note &"<br>In order to maintain long term transplant survival, we would like to make you aware of the following recommendations when caring for the POST LIVER TRANSPLANT PATIENT."
				        note = note &"<br>"
						note = note &"<br><u><b>Annual Testing</b></u>"
						note = note &"<br>Post liver transplant patients should have annual testing at the time of their transplant anniversary.  Testing should include a chest x-ray, abdominal ultrasound with Doppler, 24 hour creatinine clearance/total protein, laboratory testing.  Laboratory testing includes a basic metabolic panel, hepatic panel, GGT, CBC, INR, Magnesium, Phosphate, 12-hour trough level of the Tacrolimus, Cyclosporine or a 24- hour Sirolimus level.  Biopsies are based on patient disease, i.e., hepatitis C will receive an annual biopsy.  Other diseases will receive years 1-5-10-15-20." 
						note = note &"<br>"
						note = note &"<br>Imaging post-transplant in the hepatocellular carcinoma patient are based review of the explant using the PREDICTING CANCER RECCURENCE SCORE (PCRS) or as determined by the reviewing Hepatologist.  If indicated, the CT will be completed in-conjunction with a serum alpha-feta protein to monitor for recurrence."  
						note = note &"<br>"
						note = note &"<br><u><b>Dental Care</b></u>"
						note = note &"<br>We recommend patients have regular dental check-ups and maintain good oral care.  Lifetime use of immunosuppressants can cause gingival hyperplasia and increase their risk for gum diseases.   As of 2007, the American Heart Association put out new guidelines for dental procedures.  Antimicrobial prophylaxis for dental procedures is now recommended only for patients at highest risk of severe consequences from endocarditis who are undergoing the highest-risk dental procedures."
						note = note &"<br>"
						note = note &"<br><u><b>Diabetes</b></u>"
						note = note &"<br>Post transplant hyperglycemia/diabetes is often drug-induced in patients taking prednisone and is often exacerbated by tacrolimus.  The Diabetic Care Nurse Practitioner or UWMC Diabetic Care Center routinely monitors the patient's progress while being seen in clinic post transplant.  When patients resume care with the primary care physician and are still on insulin, we encourage them to continue monitoring their blood sugars closely.  Patients may be transitioned off of insulin if blood sugars are stable and controlled as the prednisone is tapered off.   Referral to Diabetic Care Center:  206-598-4882."
						note = note &"<br>"
						note = note &"<br><u><b>Hypertension</b></u>"
						note = note &"<br>Hypertension is an almost universal occurrence in liver transplant patient, usually due to tacrolimus or cyclosporine and steroids.  Many patients with pre-existing hypertension often will have a worsening of their hypertension post transplant and require more intensive medical therapy. Diuretics and anti-hypertensives are often required.  Certain antihypertensives agents such as verapamil, diltiazem and nicardipine interact with Tacrolimus, cyclosporine and Sirolimus and should be avoided if possible."
						note = note &"<br>"
						note = note &"<br><u><b>Hyperlipidemia</b></u>"
						note = note &"<br>We recommend that you monitor your patient with fasting cholesterol and triglycerides every three months.  In the event a statin is required, we recommend pravastatin." 
						note = note &"<br>"
						note = note &"<br>Cyclosporine, Sirolimus, or tacrolimus all inhibit the CYP 3A4 enzyme.  It has been documented that potent CYP 3A4 inhibitors tend to produce 10 to 20-fold increases in simvastatin and lovastatin levels therefore increasing the risk of statin-induced myopathy and rhadomyolysis.  On the other hand, pravastatin is metabolized via the glucoronidation pathway and not by the CYP 3A4 pathway, thus the use of pravastatin would avoid the harmful interaction." 
						note = note &"<br>"
						note = note &"<br><u><b>Immunizations</b></u>"
						note = note &"<br>Annual flu shots and pneumovax vaccine every 5 years post transplant is recommended. Post-transplant recipients should <u>never</u> have small pox vaccine, shingles or any live vaccines."
						note = note &"<br>"
						note = note &"<br><u><b>Immunosuppression</b></u>"
						note = note &"<br>Immunosuppression is a critical post-operative factor that predisposes transplant recipients to infection. Immunosuppressive regimens have evolved in an attempt to achieve more specific control of rejection with the least impairment of overall immunity. This evolution is aimed not only at improved control of rejection but also at decreased morbidity and mortality from infections."
						note = note &"<br>"
						note = note &"<br>Tacrolimus has allowed many patients to be managed without steroids. In general, patients treated with tacrolimus appear to have decreased morbidity and mortality.  Our program's goal is to manage the immunosuppression in these patients to maximize therapeutic effect and minimize nephrotoxicity."
						note = note &"<br>"
						note = note &"<br>Our experience is that maintenance of Tacrolimus at low levels will preserve graft function and preserve renal function.  Full laboratory testing should be completed every three months indefinitely to confirm liver and renal function stability."
						note = note &"<br>"
						note = note &"<br>Testing should include a comprehensive metabolic panel, hepatic panel, CBC, INR, GGT, Magnesium, Phosphate, Cholesterol, and Triglycerides, 12-hour trough tacrolimus or cyclosporine level or a Sirolimus level.  Patients should be frequently reminded about the importance of taking tacrolimus or cyclosporine at 12-hour intervals.  Tacrolimus or cyclosporine levels should be drawn with each lab draw, approximately 12 hours after the last dose."  
						note = note &"<br>"
						note = note &"<br><u><b>Infection</b></u>"
						note = note &"<br>Although rates have decreased over time, infection is one of the most important causes of mortality and morbidity post-transplant.  The potential causes are multiple, including reactivation of disease, super-infections, organisms from the allograft as well as the environment.  Patients should be advised to be aware of possible exposures and to wash their hands thoroughly when exposed to infected individuals, human excretions, exposure in daycare, occupational setting, pet care and yard work. In patient's taking immunosuppression, signs and symptoms of infection are often blunted until the disease is far advanced.   More serious infections may include pneumocystis pneumonia, herpes, aspergillosis, varicella, CMV.  Ongoing monitoring for types of infections includes:" 
                        note = note &"<br><br>-	Viruses: reactivation of CMV, Varicella, herpes"
                        note = note &"<br>-	Bacteria: E coli, Staph"
                        note = note &"<br>-	Fungus: Candida, aspergillus, Protozoan: Pneumocystis carinii"
						note = note &"</p>"
				        note = note &"<br><p style='page-break-before: always'>"
				        note = note &"<br>"
						note = note &"<p>"
						note = note &"<br><u><b>Laboratory and Clinic FU</b></u>"
						note = note &"<br>As the patient progresses, the frequency of laboratory tests is reduced.  The following schedule is recommended if the patient progresses without complications."
						note = note &"<table border=1 ><tr><td><b>Post OP</b></td><td><b>12-24 Months</b></td><td><b>24 Months-Life time</b></td></tr>"
						note = note &"<tr><td>Routine Lab Frequency</td><td>Every 3 Months</td><td>Every 3 Months</td></tr>"
						note = note &"<tr><td>Local Clinic Visits</td><td>Every 3 Months</td><td>Every 3-6 Months</td></tr>"
						note = note &"<tr><td></td><td></td><td></td></tr>"
						note = note &"<tr><td>For HBC patients needing surveillance</td><td>HBVsab titer Monthly</td><td>HBVsab titer Monthly While on HBIG</td></tr>"
						note = note &"<tr><td>HBV PCR</td><td>Every 3 Months</td><td>Every 3 Months</td></tr>"
						note = note &"</table>"
						note = note &"<br>"
						note = note &"<br><u><b>Lifestyle</b></u>"
						note = note &"<br>Patients should be reminded that the following are associated with increased morbidity and mortality and not permitted in the post transplant phase of transplant."
						note = note &"<br>-	Alcohol, tobacco, illicit drug use and marijuana smoking"
						note = note &"<br>-	Consumption of raw meat, fish or poultry, unpasteurized food products"
						note = note &"<br>"
						note = note &"<br>Patients, who are found to be using alcohol or illicit drugs post transplant, would not be eligible for re-transplantation if it becomes medically necessary."
						note = note &"<br>"
						note = note &"<br><u><b>Other Life-style Reminders</b></u>"
						note = note &"<br>-	Always wear heavy gloves when performing gardening or yard work, hunting, bathing or cleaning pet environments."
						note = note &"<br>-	Avoid sick relative and friends"
						note = note &"<br>-	Avoid Second Hand Smoke"
						note = note &"<br>-	Avoid Contact Sports"
						note = note &"<br>-	Encourage Exercise"
						note = note &"<br>"
						note = note &"<br><u><b>Nutrition</b></u>"
						note = note &"<br>We recommend the following nutritional guidelines in the post transplant patient;" 
						note = note &"<br>Eat a variety of foods including fruits, vegetables and whole grain products;"
						note = note &"<br>Reach and maintain a healthy weight;"
						note = note &"<br>Exercise at least 30 minutes a day, 5 days a week;"
						note = note &"<br>Limit intake of high fat foods, saturated fats, cholesterol and salt;"
						note = note &"<br>Use monounsaturated fats and omega 3 fatty acids;"
						note = note &"<br>Avoid all grape fruit and grapefruit juice."
						note = note &"<br>"
						note = note &"<br>All patients received Nutrition after Your Transplant booklet with general guidelines. A 2 gm sodium restriction is helpful in controlling HTN associated with cyclosporine and tacrolimus and fluid retention from prednisone or sirolimus.  We recommend 1.5 gm calcium and 800 I. U. vitamin D each day for bone health.  Sirolimus, cyclosporine, tacrolimus and prednisone can cause hypercholesterolemia and hyperglycemia. Patients will have received more detailed and individually tailored information for blood glucose and lipid control when indicated but could require more follow-up"
						note = note &"<br>"
						note = note &"<br><u><b>Osteoporosis</b></u>"
						note = note &"<br>Most organ transplant patients develop metabolic abnormalities that overwhelm the ability of the bone to respond to stress and results in structural failure and fractures. In addition, liver disease prior to transplant is often associated with osteopenia or osteoporosis. Definitive studies on the benefits of preventive treatment in transplant candidates are lacking. University of Washington Transplant Services follows a program of pre and post transplant surveillance and is conducted under the guidance of Dr. Susan Ott from the UWMC Bone and Joint Clinic.  She has an excellent website for physicians and the lay public called: Osteoporosis and Bone Physiology <u>http://courses.washington.edu/bonephys/</u>. Education by Dr. Ott includes the importance of nutrition to assessment of risk factors for hip fractures.  We recommend that you use this site of reference to individualize the approach to osteoporosis in you patient."
						note = note &"<br>"
						note = note &"<br><u><b>Pain Medications</b></u>"
						note = note &"<br>The use of pain medications should be avoided unless the patient is experiencing considerable discomfort for which a justifiable cause has been identified upon examination.  Plain acetaminophen (less than 2 gms per day) when required is the drug of choice.  If not, the patient with ongoing pain issues should be evaluated to determine and understand the cause."
						note = note &"<br>"
						note = note &"<br>The patient should not take aspirin or other non-steroidal anti-inflammatory drugs (NSAIDS) at any time post transplant due to the risk of kidney injury."
						note = note &"<br>"
						note = note &"<br><u><b>Post Transplant Hepatocellular Cancer Surveillance</b></u>"
						note = note &"<br>Imaging post-transplant in the hepatocellular carcinoma patient are based review of the explant using the PREDICTING CANCER REOCCURENCE SCORE (PCRS).  If indicated, the CT will be completed in-conjunction with a serum alpha-feta protein to monitor for recurrence for up to 5 years following transplantation."
						note = note &"<br>"
						note = note &"<br><u><b>pregnancy Post Transplant</b></u>"
						note = note &"<br>Fertility can return within a few months after the transplant in healthy post liver transplant patients.  Successful pregnancy outcomes have occurred on tacrolimus and cyclosporine based protocols.  Patients are recommended to wait at least 24 months prior to becoming pregnant.  Mycophenolate mofetil should be discontinued prior to pregnancy due to the risk of teratogenesis."
						note = note &"<br>"
						note = note &"<br>We recommend that transplant patients who become pregnant or who wish to become pregnant, be followed by a high-risk perinatologist familiar with caring for transplant recipients.  Dr. Thomas Easterling, a perinatologist within the University system can be contacted through Medicon at 206-543-5300."
						note = note &"</p>"
				        note = note &"<br><p style='page-break-before: always'>"
				        note = note &"<br>"
						note = note &"<p>"
						note = note &"<br><u><b>Rejection</b></u>"
						note = note &"<br>To monitor for rejection and other potential complications, we request that laboratory values be drawn according to the enclosed schedule.  Please have results faxed (206-598-5976) to our office."
						note = note &"<br>"
						note = note &"<br>Rejection can occur at any time after transplantation.  Graft dysfunction or rejection can result from inadequate or sub-optimal immunosuppressive levels.  Patients should be instructed to be careful and consistent with the 12-hour dosing interval of tacrolimus or cyclosporine and 24-hour dosing with sirolimus. Special care must be taken to ensure that immunosuppression is at the target level.  Tacrolimus, sirolimus and cyclosporine levels should be drawn with each lab draw.  Full laboratory testing, including tacrolimus, sirolimus or cyclosporine should be completed over the lifetime of patients to confirm appropriate degree of immunosuppression.  Testing should include C comprehensive metabolic panel, hepatic panel, GGT, CBC, INR, Magnesium, Phosphate, Cholesterol, and Triglycerides.  In the event that laboratory findings demonstrate elevated transaminases, we may request an abdominal ultrasound with full liver flows and biopsy."
						note = note &"<br>"
						note = note &"<br><u><b>Skin Care</b></u>"
						note = note &"<br>Skin cancer is the most common malignancy arising in the post liver transplant setting. Although squamous cell carcinoma is the most common cutaneous malignancy in this population, basal cell carcinoma, melanoma, and Kaposi s sarcoma, as well as uncommon skin malignancies, may occur. Prophylactic measures to reduce the risk for additional photodamage and malignant transformation should be taken.  Patients should be encouraged to wear sunscreen year around with a protection factor of SPF of 30 or higher.  We recommend that the patient have a total body evaluation annually by a Dermatologist."
						note = note &"<br>"
						note = note &"<br><u><b>travel</b></u>"
						note = note &"<br>It is important to travel safely and be aware of potential risks when traveling after transplant. Traveling outside of the USA as well as to certain parts of the US can pose significant risks in transplant patients. Please notify your transplant coordinator if you are planning to travel to the Southwest United States or outside of the United States, Canada, or Western Europe. Traveling to less developed areas could increase the risk of serious infections.  Well in advance of travel, patients should  be evaluated by an Infectious Disease provider and receive all recommended vaccines (except live vaccines).  When traveling particularly in less-developed areas, the transplant patient should be instructed to use bottled water only, avoid raw friends and vegetables and eat only well cooked meats.  For questions, please contact the patient's Transplant Coordinator."
						
	    If Request.Form("btnSubmit") = "SEND" Then 
	
	            response.write request.Form("txtNote")
	         
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,"","","","","",""		
		        
		                strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Tx Discharge letter','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing	
	    Else			%>
				<form action="letterDischargeMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
			    <input type="hidden" name="Action" value="Update" ID="Hidden2">
			    <input type="hidden" name="txtMDID" value=<%=Request.Form("txtMDID")%> >
		        <input type=submit name=btnSubmit value="SEND" >
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>						
				
				<%response.write note%>
				
				
	   <% End If	
	        
	    		
	Else%>

				<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS2("FName")&" "& objRS2("LName")%>, <%if Len(objRS2("Prefixe"))>0 then response.Write objRS2("Prefixe") else response.Write "MD"%>
						<%If Len(objRS2("Address1"))>0 then response.write"<br>"&objRS2("Address1")%>
						<br><%=objRS2("Address2")%>
						<br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%>
						<br>
						<br>Re: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("HospitalNum")%>
						<br>
						<br>Dear <%=objRS2("FName")&" "& objRS2("LName")%>, <%if Len(objRS2("Prefixe"))>0 then response.Write objRS2("Prefixe") else response.Write "MD"%>,
						<br>

						<form action="LetterDischargeMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" ID="Hidden1">
							<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
							<input type="hidden" name="txtMDID" value=<%=Request.Form("txtMDID")%> >
						<br><%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("FirstName")&" "& objRS("LastName")%> underwent 
						
                        <input type=text name="txtTXTYpe" size=15 value=Liver >
						
												
						transplantation on <%=FormatDateTime(objRS("TxDate"),0)%> for 
						
							<textarea rows=1 cols=100 name="txtDx" ID="Textarea4">ENTER DIAGNOSIS HERE</textarea>	
						
						and is medically ready to return to you for primary care. Enclosed in this packet are a medication list, lab protocol, pathology and radiology reports, and discharge summaries.
						<br>
						
						
							<textarea rows=6 cols=100 name="txtPostOP" ID="Textarea5">ENTER POST OP COURSE HERE</textarea>	
						
						<br><%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>'s CMV status is Donor <%if DonorCMV="POS" then response.Write "Positive"%><%if DonorCMV="NEG" then response.Write "Negative"%> - Recipient <%=RecCMV%>. 
						<br>
						<br>To monitor for rejection and other potential complications, we request that laboratory values be drawn according to the enclosed schedule
						<b>Please have results faxed (206-598-5976) to our office.</b> <b>We will continue to monitor and change immunosuppression for the lifetime of the patient.</b> We plan to see for routine evaluation at 6 and 12 months post transplant and annually. We would appreciate any
						ongoing clinic/procedure reports faxed to us as well. Please do not hesitate to call us with any questions or concerns.
						<br>
						<br>At this point after transplantation, has been instructed to contact your office regarding any health care issues. Please notify us of any complications that arise.  
						We may request that, for serious illness, the patient be hospitalized at UWMC for adjustment of immunosuppression and/or any abdominal surgery. In emergency situations, 
						<b>the On-Call Transplant PA or Fellow may be reached through the paging operator, 206-598-6190.</b>
						<br>
						<br>Also, please notify us in the event your patient develops long-term complications such as avascular necrosis or cancers; this assists us in maintaining an accurate database monitoring patient outcomes.  
						<br>
						<br>Patients have been instructed to notify you with a temperature of 101 or greater.  If fever persists, a work-up should include a CBC with differential, chest x-ray, urinalysis, urine culture, blood cultures and repeat liver function tests.
						<br>
						<br>We may request that serum titers for CMV and EBV be drawn and that the patient possibly return to UWMC for further evaluation, particularly if a liver biopsy is indicated to differentiate viral infections or rejection.  More serious infections may include pneumocystis pneumonia, herpes, aspergillosis, varicella, and EBV/EBV associated lymphoma.  If a source of fever were identified, we would request the patient is started on appropriate antibiotic coverage and the response monitored.  When prescribing antibiotics it is important to realize that Macrolide antibiotics interact with Tacrolimus, drastically increasing the blood levels.  It comes to our attention when we see elevated Tacrolimus levels and subsequently elevated BUN and creatinine levels.
						<br>
						<br>We would greatly appreciate your help in letting us know if there is a need for use of these antibiotics in post-transplant patients, so that adjustments of the dose of immunosuppression can be made and follow lab work more closely during this time.  Acetaminophen may be given for fever; patients are instructed to avoid other over the counter drugs without consultation.  If chicken pox develops, we would like to be notified and have the patient return to UWMC for intravenous Acyclovir and immunosuppression adjustments.
						<br>
						<br>Hypertension is an almost universal occurrence in liver transplant patient, usually due to Tacrolimus and steroids.  Diuretics and anti-hypertensives are often required.
						<br>
						<br>Patients are encouraged to practice good dental hygiene, including the use of dental floss and routine dental examinations every 6 months.  As of 2007, the American Heart Association put out new guidelines for dental procedures.  Antimicrobial prophylaxis for dental procedures is now recommended only for patients at highest risk of severe consequences from endocarditis who are undergoing the highest-risk dental procedures.
						<br>
						<br>We recommend the use of sunscreen when outdoors and contraindicate any tobacco use (chewing or smoking) and/or alcohol consumption.
						<br>
						<br>Patients are counseled to avoid the use of NSAIDs to prevent the potential renal damage that may results due to interaction with Tacrolimus.  Normal activity is encouraged with the exclusion of activities causing trauma to the abdomen.  Transplant patients are encouraged to receive annual flu shots, but should not receive any live virus vaccines.   It is our recommendation that the pneumococcal vaccine be repeated every 5 years post transplant.
						<br>
						<br>The patient has been requested to arrange an appointment with you within the next 2 weeks.  We have requested that address medication refills, lab standing orders, and follow up care at this initial clinic visit.
						<br>
						<br>Again, please do not hesitate to contact us if you have any questions regarding <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>'s care or issues regarding liver transplantation.  I look forward to partnering with you in caring for your patient.
						<br>
						<br>
						<br>Thank you for allowing us to participate in the care of this patient.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&objRS4("Prefixe")%>
						<br>Clinical Transplant Coordinator
						<br>Phone <%=objRS4("Phone")%>
						<br>
						<br>
						<br>Cc: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF%>
						
							<%If objRS1("PhysicianID")<>Cint(Request.Form("txtMDID")) then%>

							<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<br>
						<%	End If
							objRS1.MoveNext
							Loop%>

						<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br>
						<br>
						<br><u>See Enclosed Medication List</u>
						
						<br><p style="page-break-before: always">
						
						
						<br>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>Patient Name: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>
						
						<br><center><p><b>Liver Transplant Recipient - Follow Up Laboratory Protocol</b></center>
						<br>
						<br>Please request the lab orders to be placed under your name with a copy to our office. These laboratory results are to be <b>faxed to:</b>
						<br><center><p><b>(206) 598-5976, attention: <%=objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&objRS4("Prefixe")%></b></center>
						<br>
						<p>
						<br>Mailing address: University of Washington Medical Center
						<br><center><p>Attn: <%=objRS4("EmployFName")&" "&objRS4("EmployLName")&" "&objRS4("Prefixe")%>
										<br>Box 356175
										<br>1959 NE Pacific Street
										<br>Seattle, WA 98195
										<br>Phone: <%=objRS4("Phone")%></center>
						<br>
						<br>Please order the following laboratory tests:
						<br>
						<br>Basic Chemistry Panel
						<br>Liver function tests (total bili, ALT, AST, Alk Phosphate, and Albumin)
						<br>GGT
						<br>PT/INR
						<br>CBC w/Platelets
						<br>Magnesium
						<br>Phosphate
						<br>Lipid Panel (3-6 months)
						<br>
						
							<textarea rows=3 cols=100 name="txtImmuno" ID="Textarea6">ENTER IMMUNO MEDS HERE</textarea>	
						
						<br>
						<br>
						<br>The following schedule is recommended if the patient progresses without complications.
						<br>
						<br>3-6 months post transplant: <b>Labs:</b> Twice a month <b>Clinic visits:</b> Monthly
						<br>6-12 months post transplant: <b>Labs:</b> Monthly <b>Clinic visits:</b> Once every 3 months
						<br>>1 year: <b>Labs:</b> Once every 3 months <b>Clinic visits:</b> Once every 3 months
						<br>
						<br>Patients are asked to return to the UWMC at 6 months, 12 months, and annually post op for follow up evaluation and biopsies.
						<br>
						<br>Medications:  All immunosuppressive medications will continue to be refilled by the transplant team at the UWMC, however we ask that all other medications be ordered
						by either the primary care physician or GI at this point in 's care. Please feel free to contact us if you have any questions or concerns regarding drug interactions or current medications.				
						
						<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit2"></form>
					
    <%End If
				'Close and dereference database objects
					UserRS.Close
					Set UserRS=Nothing
					objRS4.Close
		            Set objRS4 = Nothing
		            
		            objRS2.Close
		            Set objRS2 = Nothing
		            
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
