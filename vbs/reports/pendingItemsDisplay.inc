<STYLE TYPE="text/css"> <!-- .indented { padding-left: 50pt; padding-right: 50pt; } --> </STYLE> 
<%if objRS("PatientType")="Donor" then

icounter=1

Set objRS2 = Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select* from AdditionalStudies where StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

Do While not objRS2.EOF%>

<%if objRS2("Study")="24h Ur" then%>
<br><%=icounter%>. Two 24 hour urine collection for creatinine clearance and protein
<%End If%>

<%if objRS2("Study")="Urinalysis" then%>
<br><%=icounter%>. Repeat Urinalysis
<%End If%>

<%if objRS2("Study")="BP Doc" then%>
<br><%=icounter%>. Completion of blood pressure documentation
<%End If%>

<%if objRS2("Study")="Pap Smear" then%>
<br><%=icounter%>. Pap smear results
<%End If%>

<%if objRS2("Study")="Psych" then%>
<br><%=icounter%>. Psychological evaluation by Dr. Wayne Bentham- Referral has been submitted
<%End If%>


<%if objRS2("Study")="CTA" then%>
<br><%=icounter%>. CTA of abdomen to be scheduled after completion of Urine testing
<%End If%>

<%if objRS2("Study")="PPD skin test" then%>
<br><%=icounter%>. PPD skin test
<%End If%>

<%if objRS2("Study")="Pr/Cr Ratio" then%>
<br><%=icounter%>. Spot urine for Albumin (protein/creatinine ratio). This can be one void or spot sample. No special dietary or testing restrictions needed.
<%End If%>

<%if objRS2("Study")="Blood draw" then%>
<br><%=icounter%>. Comprehensive and serology blood draw test for HIV, Hepatitis and other viruses. This includes a cholesterol test. <u>Please do this blood draw fasting. Nothing by mounth for 12 hrs prior to blood draw (water is ok).</u>
<%End If%>

<%if objRS2("Study")="Surgeon Eval" then%>
<br><%=icounter%>. Surgeon Clinic visit
<%End If%>

<%if objRS2("Study")="Other specify" then%>
<br><%=icounter%>. <%=objRS2("Other")%>
<%End If%>


<%objRS2.MoveNext
icounter=icounter+1
Loop

objRS2.Close
Set objRS2 = Nothing%>

<%elseif objRS("Organ")="Liver" or objRS("Organ")="Intestine"  then %>
<ul>
<%if objRS1("LTXW") then%>
<li><b>LTXW 1, 2, 4 Blood Draw:</b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.
<br><br><%End If%>

<%if objRS1("ABO") then%>
<li><b>ABO/blood typing:</b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("ABDCT") then%>
<li><b>Abdominal CT: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("ABDMRI") then%>
<li><b>Abdominal MRI: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("ChestCT") then%>
<li><b>Chest CT: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("PFT") then%>
<li><b>Pulmonary Function Testing: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("BoneScan") then%>
<li><b>Bone Scan: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("Anesthesia") then%>
<li><b>Pre-Anesthesia Consult: </b> You have been referred to the Department of Anesthesiology for further evaluation. This department will be contacting you to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("DDC") then%>
<li><b>Digestive Disease Center Consult: </b> You have been referred to the Digestive Disease Center for further evaluation. This department will be contacting you to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("ChestXRay") then%>
<li><b>Chest X-Ray:</b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("VagUS") then%>
<li><b>Transvaginal Ultrasound: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("HeadCT") then%>
<li><b>CT of the head: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("HeadMRI") then%>
<li><b>MRI of the head: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("StressTest") then%>
<li><b>Cardiac Stress test: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("ABG") then%>
<li><b>Arterial Blood Gas: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>

<%if objRS1("FinClear") then%>
<li><b>Financial Clearance: </b> This requires no action on your part. Our financial coordinators will be contacting your insurance for final authorization for liver transplant. We will notify you once this has been completed. 
<br><br><%End If%>


<%if objRS1("EKG") then%>
<li><b>EKG: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


 <%if objRS1("ECHO") then%>
<li><b>Echocardiogram: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("TXEdClass") then%>
<li><b>Transplant Education Class: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>




<%if objRS1("Nutrition") then%>
<li><b>Nutrition follow-up: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("SurgEval") then%>
<li><b>Surgeon's evaluation: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("PreOLT") then%>
<li><b>Pre-liver Transplant clinic: </b>Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
<br><br><%End If%>


<%if objRS1("USTIPS") then%>
<li><b>Ultrasound of TIPS: </b>An ultrasound of your TIPS will be necessary as part of your medical testing. Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.
<br><br><%End If%>


<%if objRS1("EGD") then%>
<li><b>EGD: </b>Please have the results of this test faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>


<%if objRS1("COLON") then%>
<li><b>Colonoscopy: </b>Please have the results of this test faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>



<%if objRS1("DEXA") then%>
<li><b>Dexascan: </b>Please have the results of this test faxed to your nurse coordinator at <%=objRS("Fax")%>.
 <br><br><%End If%>



<%if objRS1("HepA") then%>
<li><b>Hepatitis A: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>

<%if objRS1("HepA2") then%>
<li><b>Hepatitis A vaccination #2: </b>You are currently due for the next shot in the vaccination series. Please contact your primary care physician and have them fax record of this to <%=objRS("Fax")%>.
<br><br><%End If%>

<%if objRS1("HepB") then%>
<li><b>Hepatitis B: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
 <br><br><%End If%>

<%if objRS1("HepB2") then%>
<li><b>Hepatitis B vaccination #2: </b>You are currently due for the next shot in the vaccination series. Please contact your primary care physician and have them fax record of this to <%=objRS("Fax")%>.
<br><br><%End If%>

<%if objRS1("HepB3") then%>
<li><b>Hepatitis B vaccination #3: </b>You are currently due for the next shot in the vaccination series. Please contact your primary care physician and have them fax record of this to <%=objRS("Fax")%>.
<br><br><%End If%>

<%if objRS1("HepBBoost") then%>
<li><b>Hepatitis B booster: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
 <br><br><%End If%>

<%if objRS1("Tetanus") then%>
<li><b>Diphtheria/tetanus/pertussis booster: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>


<%if objRS1("Zoster") then%>
<li><b>Zostavax (Shingles Vaccine): </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>	


<%if objRS1("Financial") then%>
<li><b>Financial Concerns: </b> Your current medical insurance is adequate to cover all anticipated costs related to transplantation at this time, however, the committee has concerns about future financial burdens you would incur after transplant. Please contact the UWMC Financial Coordinator at 206-598-6083 to discuss this concern.
<br><br><%End If%>

<%if objRS1("MMR") then%>
<li><b>MMR: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>



<%if objRS1("Pneumovax") then%>
<li><b>Pneumovax: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>

<%if objRS1("Twinrix") then%>
<li>
<b>Twinrix: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br>
<%End If%>

<%if objRS1("Prevnar") then%>
<li>
<b>Prevnar-13: </b>Please have documentation of this vaccine's administration faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br>
<%End If%>

<%if objRS1("PPD") then%>
<li><b>Tuberculosis skin test - PPD: </b>Please have the results of this test faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>

<%if objRS1("Quantiferon") then%>
<li><b>Quantiferon: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.
<br><br><%End If%>



						<%if objRS1("24HrUr") then%>
<li><b>24 hour Urine collection: </b> Please have the results of this test faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>



<%if objRS1("Mammo") then%>
<li><b>Mammogram: </b> Please have the results of this test faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>



<%if objRS1("PAP") then%>
<li><b>Pap smear: </b> Please have the results of this test faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>



<%if objRS1("DENTAL") then%>
<li><b>Dental clearance: </b> Please have this clearance faxed to your nurse coordinator at <%=objRS("Fax")%>.
<br><br><%End If%>






<%if objRS1("ChemDepend") then%>
<li><b>Chemical Dependency Evaluation: </b>Obtain a thorough chemical dependency treatment evaluation at a state-certified chemical dependency treatment center in your community. Please take this letter with you to the appointment so that the provider can see the following instructions:
<P CLASS="indented"> 
<b>This evaluation should include a thorough substance use history, the results of any diagnostic testing ( i.e. MAST, SASSI, or such similar instruments) and a narrative outline of the patient's ASAM Patient Placement Criteria; Dimensions 1 through 6. If treatment is recommended, the documentation should also include a Treatment Plan and/or Intake Summary, and subsequent Monthly Status Reports. Any Transfer or Discharge Summaries should also be released when applicable, as well as any toxicology screening results. </b> 
</p>
Please keep a current Release of Information so that the treatment center can send the requested documentation, or communicate with your transplant social worker by telephone, fax, or mail, as appropriate. <b><u> You will be expected to maintain compliance with any treatment recommendations.</u></b>
<br><br><%End If%>


<%if objRS1("IOP") then%>
<li><b>Intensive Outpatient Chemical Dependency Treatment: </b>Enroll in an Intensive Outpatient chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a Consent to Obtain Information or Release of Information form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> 
<br><br><%End If%>


<%if objRS1("OutptCD") then%>
<li><b>Outpatient Chemical Dependency treatment: </b>Enroll in an Outpatient chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> 
<br><br><%End If%>

<%if objRS1("CDRelapsePrev") then%>
<li><b>Relapse Prevention Chemical Dependency treatment: </b>Enroll in a Relapse Prevention chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> 
<br><br><%End If%>

<%if objRS1("CDatLevel") then%>
<li><b>Chemical Dependency treatment at level determined by provider: </b>Enroll in a chemical dependency treatment at the level determined by the provider. This might include Intensive Outpatient, Outpatient or Relapse Prevention treatment. This type of treatment must be in a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> 
<br><br><%End If%>

<%if objRS1("Inptreat") then%>
<li><b>Inpatient Chemical Dependency Treatment: </b>Enroll in Inpatient chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a Consent to Obtain Information or Release of Information form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course.</b> 
<br><br><%End If%>

<%if objRS1("MaintIOP") then%>
<li><b>Maintain compliance with chemical dependency treatment.</b> You must continue to maintain in chemical dependency treatment. You will be expected to maintain strict compliance with the guidelines of your treatment facility. You will be expected to attend treatment regularly, and eventually complete the treatment course.
<br><br><%End If%>

<%if objRS1("Methadone") then%>
<li><b>Methadone Maintenance: </b>Enroll in a structured Methadone Maintenance Treatment program at a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> 
<br><br><%End If%>


<%if objRS1("CommunityRecovery") then%>
<li><b>Community Recovery Participation: </b>Regardless of any treatment recommendations, or treatment plan, <b>regular participation in community-based recovery support groups</b> (such as Alcoholics Anonymous and/or Narcotics Anonymous) will help build your clean and sober support system and decrease your risk of relapse. Please provide documentation of a minimum of <u>twice weekly</u> attendance using the enclosed Attendance Verification Logs. Use one form for each month and return the form to your social worker by the 10th of the following month.
Contact your Social worker when you no longer have logs and need additional paperwork. <b><i>The transplant program will continue to monitor your attendance until you receive a transplant. </b></i> 
<br><br><%End If%>


<%if objRS1("CarePlan") then%>
<li><b>Care Plan:</b> Provide a list of family members and/or friends whom you regard as potential caregivers, including their names, relationship to you, their role in your care, addresses, and telephone numbers. Your caregivers will need to participate in pre-discharge teaching, provide you continuous caregiver support after discharge in the Seattle area, and transport and escort you to multiple medical appointments before and after the surgery. This list will establish that you have a solid support system prior to any potential hospitalization. Please use the <b><i>Pre- and Post-Operative Care Plan </b></i>form given to you in your Social Work meeting. 
<br><br><%End If%>

<%if objRS1("AdvanceDirective") then%>
<li><b>Advance Directives: </b>Return a copy of your <b><i>Power of Attorney for Health Care and your Advanced Directive </i>("Living Will").</b> You should retain a copy and give the original to your designated Attorney-in-Fact.
<br><br><%End If%>

<%if objRS1("Psych") then%>
<li><b>Psychiatric Evaluation: </b>Obtain a current <b> Psychiatric Evaluation </b>from a licensed Psychiatrist. This evaluation is needed in order to determine clarity of diagnosis, medication need, and baseline emotional stability. You may contact a Psychiatrist in your community for this consultation.
Please take this letter with you to your appointment so that the provider can see the following instructions: 
<P CLASS="indented"> 
<b>This evaluation should include the standard assessment of a patient's present and historical psychiatric/psychological state and biopsychosocial formulation that also addresses any psychiatric/psychological risk for the patient going through a complex experience, such as transplant. This would include the standard sections of a psychiatric evaluation: History of Present Illness, Past Psychiatric History, Family Psychiatric History, Social History, Assessment of Current Medical Illness, Current Medications, Allergies, Comprehensive Mental Status Examination, Assessment, Psychiatric Axis Diagnosis (including GAF), and Recommendations. </b> 

</p>Please sign a release with this provider to have the records sent to the UWMC in care of your Transplant Coordinator. <b> You would be expected to follow through with any recommendations made by this provider. </b> 
<br><br><%End If%>


<%if objRS1("PsychTreat") then%>
<li><b>Psychiatric Treatment: </b>Establish and continually participate in regularly scheduled psychiatric treatment in your community if indicated through your psychiatric evaluation. This type of intervention may help maintain your current psychological stability and consequently improve your ability to focus on building the emotional reserves needed to focus on the transplant process. You can ask your current provider for a referral. 
<br><br><%End If%>

<%if objRS1("ReleaseInfo") then%>
<li><b>Consent for Release of Information: </b>Please sign and return the enclosed Consent to Obtain Information in order for us to access records of previous or ongoing treatment from your other healthcare providers.
<br><br><%End If%>


<%if objRS1("NoSmoking") then%>
<li><b>Abstain from smoking. </b>You may contact your primary care provider if you need assistance with a smoking cessation program. You may also contact the<i> Tobacco Quit Line </i>at 1-877-270-7867.
<br><br><%End If%>

<%if objRS1("ContinueNoSmoking") then%>
<li><b>Maintain Abstinence from Smoking: </b>Maintain abstinence from smoking and using any form of nicotine products. 
<br><br><%End If%>

<%if objRS1("RecommNoSmoking") then%>
<li><b>Smoking Recommendations: </b>We strongly recommend that you abstain from smoking and maintain abstinence from any form of nicotine use. You may contact your primary care provider if you need assistance with a smoking cessation program. You may also contact the <i>Tobacco Quit Line </i>at 1-877-270-7867. 
<br><br><%End If%>


<%if objRS1("Pain") then%>
<li><b>Pain Consultation: </b>The Policy on Substance Use and Liver Transplant discourages the chronic use of narcotic pain medications. As a result, you must obtain a pain consultation with a local pain treatment clinic or pain management specialist in order to clarify your specific pain syndrome and need for ongoing narcotic pain medication. Within the evaluation, there must be clarification or justification of your use of pain medications. In addition, if you could utilize a non-narcotic form of pain control a plan for transition must be created and documentation sent to the UWMC in care of your Nurse Coordinator. 
<br><br><%End If%>

<%if objRS1("PainDone") then%>
<li><b>Pain Consult Recommendations: </b>A pain consultation that was conducted has been reviewed by the Liver Transplant Committee. You are requested to follow through with all treatment recommendations prescribed by the evaluator. 
<br><br><%End If%>

<%if objRS1("EstPain") then%>
<li><b>Establish Pain Management Care: </b>Establish care with a local pain treatment clinic or pain management specialist and remain in compliance with their pain management protocol and/or medication regime.
<br><br><%End If%>

<%if objRS1("SW") then%>
<li><b>Social work follow-up: </b> Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
You will be asked to return with designated caregiver(s).
<br><br><%End If%>


<%if objRS1("ToxScreen") then%>
<li><b>Random Drug and Alcohol Screen: <u><i>Within 24 hours of receipt of this letter,</i></u></b> please contact your Primary Care Provider or local medical laboratory and submit to the following tests:
<b>
<br>a. Alcohol Screen
<br>b. Drug Screen: Urine with Cannabinoids (THC)
<br><br>Failure to undergo such a test will be interpreted the same as a positive test. As a result, you will not be considered for listing until six months following a negative follow-up test. 
<br><br>A lab is enclosed for your convenience. Have the lab fax the results to the attention of the <b>Transplant Nurse Coordinator at <%=objRS("Fax")%>.</b> 
<br><br>Please note: If you receive this letter on a weekend and are unable to contact your Primary Care Physician you must present to your local Emergency Department (with this note in hand) for your lab draw.
</b>
<br><br><%End If%>

<%if Len(objRS1("CONSULT"))>0 then%>
<li><b><%=objRS1("CONSULT")%> Consultation: </b> You have been referred to the Department of <%=objRS1("CONSULT")%> for further evaluation. This department will be contacting you to schedule this appointment.
<br><br><%End If%>

<%if Len(objRS1("CONSULT2"))>0 then%>
<li><b><%=objRS1("CONSULT2")%> Consultation: </b> You have been referred to the Department of <%=objRS1("CONSULT2")%> for further evaluation. This department will be contacting you to schedule this appointment.
<br><br><%End If%>

<%if Len(objRS1("CONSULT3"))>0 then%>
<li><b><%=objRS1("CONSULT3")%> Consultation: </b> You have been referred to the Department of <%=objRS1("CONSULT3")%> for further evaluation. This department will be contacting you to schedule this appointment.
<br><br><%End If%>



<%if Len(objRS1("Bullet1"))>0 then%>
<li><b><%=objRS1("Bullet1")%>: </b> 
<%if objRS1("Bullet1PickList")="Dept will contact you" then response.write "You have been referred to the Department of "&objRS1("Bullet1")&" for further evaluation. This department will be contacting you to schedule this appointment."%>
<%if objRS1("Bullet1PickList")="Contact PCC" then response.write "Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment."%>
<%if objRS1("Bullet1PickList")="Fax to NC" then response.write "Please have the result of this test faxed to your nurse coordinator at 206-598-5334."%>

<%=objRS1("Bullet1Text")%>
<br><br><%End If%>

<%if Len(objRS1("Bullet2"))>0 then%>
<li><b><%=objRS1("Bullet2")%>: </b> 
<%if objRS1("Bullet2PickList")="Dept will contact you" then response.write "You have been referred to the Department of "&objRS1("Bullet2")&" for further evaluation. This department will be contacting you to schedule this appointment."%>
<%if objRS1("Bullet2PickList")="Contact PCC" then response.write "Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment."%>
<%if objRS1("Bullet2PickList")="Fax to NC" then response.write "Please have the result of this test faxed to your nurse coordinator at 206-598-5334."%>
<%=objRS1("Bullet2Text")%>
<br><br><%End If%>

<%if Len(objRS1("Bullet3"))>0 then%>
<li><b><%=objRS1("Bullet3")%>: </b> 
<%if objRS1("Bullet3PickList")="Dept will contact you" then response.write "You have been referred to the Department of "&objRS1("Bullet3")&" for further evaluation. This department will be contacting you to schedule this appointment."%>
<%if objRS1("Bullet3PickList")="Contact PCC" then response.write "Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment."%>
<%if objRS1("Bullet3PickList")="Fax to NC" then response.write "Please have the result of this test faxed to your nurse coordinator at 206-598-5334."%>
<%=objRS1("Bullet3Text")%>
<br><br><%End If%>

</ul>


<%Else
icounter=0

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Stop Smoking' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Stop Smoking <%=objRS1("Other")%> - documented by negative blood screening
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Dietary' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>
<br><%=icounter%>. Weight loss <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Records Requested' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>
<br><%=icounter%>. Records Requested <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Vaccination Records' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>
<br><%=icounter%>. Vaccination Records Requested <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Recent H&P' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>
<br><%=icounter%>. Recent History and Physical or Clinic Note, medication list (especially events) <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Dialysis Center Report' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>
<br><%=icounter%>. Dialysis Center Report: recent records (recent KT/V, problems, compliance concerns) <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Recent Labs' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>
<br><%=icounter%>. Recent Labs: Basic Metabolic Panel, LFT's, Lipid Panel, CBC <%=objRS1("Other")%>
<%If objRS1("AtUW") then response.write "<br><i>You will be contacted by the UWMC Patient Care Coordinator </i>"%>	
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing






Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='GFR' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Please monitor labs, we are unable to list until GFR is 20 or less <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Prostate Specific Antigen' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Prostate Specific Antigen <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Cardiac Stress' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Cardiac stress - Exercise test with Myocardial perfusion imaging. Upgrade to Adenosine if unable to meet predicted maximal heart rate response <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='ECHO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF 
icounter=icounter+1%>

<br><%=icounter%>. Cardiac ECHO <%=objRS1("Other")%>
<%objRS1.MoveNext
loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study in ('Cardiac Consult','Cardiac Consult (Edmonds)','Cardiac Consult (Eastside Specialty Clinic)') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Cardiac consult <%=objRS1("Other")%> 
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Cardiac MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br>
	<%=icounter%>. Cardiac MRI <%=objRS1("Other")%>
	<%objRS1.MoveNext
	Loop%>

		<%objRS1.Close
		Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Coronary Angio' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Coronary Angiogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Duplex Carotid Arterial' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Vascular duplex: carotid arterial <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Duplex Iliac, Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Vascular duplex: iliac and lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Duplex Carotid, Iliac, Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Vascular duplex: carotid, iliac and lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study in ('CTA','CT Aortogram') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. CT aortogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Tx Surgeon Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Transplant surgeon visit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Tx Team Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Transplant team visit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Tx Nephrology Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Transplant Nephrology visit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. <%=objRS1("Other")%> ultrasound
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Abdominal US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Complete Abdominal Ultrasound <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Renal US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Renal ultrasound
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. CT-<%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Abdominal CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Abdominal CT
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='CT KUB' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. CT KUB (Kidney, Ureter and Bladder)
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Abdominal MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Abdominal MRI
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where (Study='CTAbdomen' or Study='CT Abdomen' ) and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Abdominal CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where (Study='CT Chest' or Study='CTChest' or Study='Chest CT') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Chest CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Chest/Abdomen CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Chest/Abdomen CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Chest/Abdomen/Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Chest/Abdomen/Pelvis CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Abdomen/Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Abdomen/Pelvis CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where (Study='Colon' or Study='Colonoscopy' ) and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Colonoscopy <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='EGD' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. EGD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Pelvis US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Pelvis Ultrasound <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='VCUG' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. VCUG <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='BVI&Uroflow' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. BVI with uroflow <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='CXR' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Chest x-ray <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='EKG' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. EKG <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Pap Smear' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Recent PAP smear <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Mammogram' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Mammogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='ABO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Blood type needed for transplant listing <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='D&A Assessment' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Drug and Alcohol Assessment <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='PPD skin test' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Results of PPD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Vaccinations' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Vaccinations: <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing




Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Renal Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Re-visit in kidney care clinic <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='ID Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Infectious Disease Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Oncology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Oncology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br>
	<%=icounter%>. MRI <%=objRS1("Other")%>
	<%objRS1.MoveNext
	Loop%>
		<%objRS1.Close
		Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Social work' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Follow up with Jeff Harder, MSW with a post op plan for support <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where (Study='Psych' or Study='Psych Consult') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Psychiatry consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where (Study='Pulm consult' or Study='Pulmonary consult')  and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Pulmonary consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Dental' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Dental clearance <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Hepatology consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Hepatology consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Neurology consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Neurology consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Education' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Transplant Education: Review the DVD and education manual
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='PVD' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. PVD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Barium Enema' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Barium Enema <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='24CrCL/Total Protein' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. 24CrCL/Total Protein <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Dexascan' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Dexascan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='EUS' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. EUS <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='R:R Variability' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. R:R Variability <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='UGI with SBFT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. UGI with SBFT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Neck CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Neck CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='PET CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. PET CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='GI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. GI Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Urology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Urology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Ophthalmology' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Ophthalmology <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='ABGs' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. ABGs <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='PFT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. PFT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Pelvis CT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Pelvis MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Pelvis MRI <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Thyroid US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Thyroid US <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Thyroid Function test' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Thyroid Function test <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Tx Surgeon Visit (8th floor)'  and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Tx Team Visit (8th floor)' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Pre Transplant Consents' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Pre Transplant Consents - Read, sign and return <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Diabetes Care Clinic' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Tx Nephrology Revisit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. Transplant Nephrology Revisit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Other specify' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
icounter=icounter+1%>

<br><%=icounter%>. <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



%>


<%end If%>