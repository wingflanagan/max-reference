<STYLE TYPE="text/css"> <!-- .indented { padding-left: 50pt; padding-right: 50pt; } --> </STYLE>

<%If Request.Form("Action") = "Update" Then%>
	

<ul>
<%if objRS1("LVOPP") then%>
<li><b>LVOPP Blood Draw:</b> <%=Request.Form("txtLVOPP")%>
<br><br><%End If%>

<%if objRS1("ABO") then%>
<li><b>ABO/blood typing:</b> <%=Request.Form("txtABO")%>
<br><br><%End If%>

<%if objRS1("AFP") then%>
<li><b>AFP Testing:</b> <%=Request.Form("txtAFP")%>
<br><br><%End If%>


<%if objRS1("ABDCT") then%>
<li><b>Abdominal CT: </b> <%=Request.Form("txtABDCT")%> 
<br><br><%End If%>

<%if objRS1("ABDMRI") then%>
<li><b>Abdominal MRI: </b> <%=Request.Form("txtABDMRI")%> 
<br><br><%End If%>

<%if objRS1("ABDUS") then%>
<li><b>Abdominal US: </b> <%=Request.Form("txtABDUS")%> 
<br><br><%End If%>

<%if objRS1("AbdUSEnhanced") then%>
<li><b>Abdominal US Contrast Enhanced: </b> <%=Request.Form("txtAbdUSEnhanced")%> 
<br><br><%End If%>

<%if objRS1("ChestCT") then%>
<li><b>Chest CT: </b> <%=Request.Form("txtChestCT")%> 
<br><br><%End If%>

<%if objRS1("CardiacCT") then%>
<li><b>Cardiac CT: </b> <%=Request.Form("txtCardiacCT")%> 
<br><br><%End If%>


<%if objRS1("CardiacMRI") then%>
<li><b>Cardiac CT: </b> <%=Request.Form("txtCardiacMRI")%> 
<br><br><%End If%>


<%if objRS1("CardiacFU") then%>
<li><b>Cardiac CT: </b> <%=Request.Form("txtCardiacFU")%> 
<br><br><%End If%>



<%if objRS1("ECHOBubble") then%>
<li><b>Echo Bubble Study: </b> <%=Request.Form("txtECHOBubble")%> 
<br><br><%End If%>



<%if objRS1("PFT") then%>
<li><b>Pulmonary Function Testing: </b> <%=Request.Form("txtPFT")%> 
<br><br><%End If%>

<%if objRS1("BoneScan") then%>
<li><b>Bone Scan: </b> <%=Request.Form("txtBoneScan")%> 
<br><br><%End If%>

<%if objRS1("Anesthesia") then%>
<li><b>Pre-Anesthesia Consult: </b> <%=Request.Form("txtAnesthesia")%> 
<br><br><%End If%>

<%if objRS1("Hematology") then%>
<li><b>Hematology Consult: </b> <%=Request.Form("txtHematology")%> 
<br><br><%End If%>

<%if objRS1("Rheumatology") then%>
<li><b>Rheumatology Consult: </b> <%=Request.Form("txtRheumatology")%> 
<br><br><%End If%>

<%if objRS1("ERCP") then%>
<li><b>ERCP: </b> <%=Request.Form("txtERCP")%> 
<br><br><%End If%>

<%if objRS1("DDC") then%>
<li><b>Digestive Disease Center Consult: </b> <%=Request.Form("txtDDC")%>
<br><br><%End If%>

<%if objRS1("DTAP") then%>
<li><b>DTap Vaccination: </b> <%=Request.Form("txtDTAP")%>
<br><br><%End If%>

<%if objRS1("SCCAOncology") then%>
<li><b>SCCA Oncology Consult: </b> <%=Request.Form("txtSCCAOncology")%>
<br><br><%End If%>

<%if objRS1("CarotidDop") then%>
<li><b>Carotid Doppler: </b> <%=Request.Form("txtCarotidDop")%> 
<br><br><%End If%>
<%if objRS1("ChestXRay") then%>
<li><b>Chest X-Ray:</b> <%=Request.Form("txtChestXRay")%> 
<br><br><%End If%>


<%if objRS1("VagUS") then%>
<li><b>Transvaginal Ultrasound: </b> <%=Request.Form("txtVagUS")%> 
<br><br><%End If%>

<%if objRS1("HeadCT") then%>
<li><b>CT of the head: </b> <%=Request.Form("txtHeadCT")%> 
<br><br><%End If%>

<%if objRS1("HeadMRI") then%>
<li><b>MRI of the head: </b> <%=Request.Form("txtHeadMRI")%> 
<br><br><%End If%>


<%if objRS1("StressTest") then%>
<li><b>Cardiac Stress test: </b> <%=Request.Form("txtStressTest")%> 
<br><br><%End If%>

<%if objRS1("CoronaryAngio") then%>
<li><b>Coronary Angiogram: </b> <%=Request.Form("txtCoronaryAngio")%> 
<br><br><%End If%>


<%if objRS1("ABG") then%>
<li><b>Arterial Blood Gas: </b> <%=Request.Form("txtABG")%>
<br><br><%End If%>

<%if objRS1("FinClear") then%>
<li><b>Financial Clearance: </b> <%=Request.Form("txtFinClear")%> 
<br><br><%End If%>


<%if objRS1("EKG") then%>
<li><b>EKG: </b> <%=Request.Form("txtEKG")%> 
<br><br><%End If%>


 <%if objRS1("ECHO") then%>
<li><b>Echocardiogram: </b> <%=Request.Form("txtECHO")%> 
<br><br><%End If%>


<%if objRS1("TXEdClass") then%>
<li><b>Transplant Education Class: </b> <%=Request.Form("txtTXEdClass")%>
<br><br><%End If%>




<%if objRS1("Nutrition") then%>
<li><b>Nutrition follow-up: </b> <%=Request.Form("txtNutrition")%>
<br><br><%End If%>


<%if objRS1("SurgEval") then%>
<li><b>Surgeon's evaluation: </b> <%=Request.Form("txtSurgEval")%> 
<br><br><%End If%>


<%if objRS1("PreOLT") then%>
<li><b>Pre-liver Transplant clinic: </b><%=Request.Form("txtPreOLT")%> 
<br><br><%End If%>


<%if objRS1("PreLTx") then%>
<li><b>Pre-liver Transplant clinic: </b><%=Request.Form("txtPreLTx")%> 
<br><br><%End If%>


<%if objRS1("USTIPS") then%>
<li><b>Ultrasound of TIPS: </b><%=Request.Form("txtUSTIPS")%>
<br><br><%End If%>


<%if objRS1("EGD") then%>
<li><b>EGD: </b><%=Request.Form("txtEGD")%>
<br><br><%End If%>


<%if objRS1("COLON") then%>
<li><b>Colonoscopy: </b><%=Request.Form("txtCOLON")%>
<br><br><%End If%>



<%if objRS1("DEXA") then%>
<li><b>Dexascan: </b><%=Request.Form("txtDEXA")%>
 <br><br><%End If%>

	 <%if objRS1("Influenza") then%>
		 <li>
			 <b>Influenza (Flu Vaccine): </b><%=Request.Form("txtInfluenza")%>
			 <br>
				 <br>
					 <%End If%>

<%if objRS1("HepA") then%>
<li><b>Hepatitis A: </b><%=Request.Form("txtHepA")%>
<br><br><%End If%>

<%if objRS1("HepA2") then%>
<li><b>Hepatitis A vaccination #2: </b><%=Request.Form("txtHepA2")%>
<br><br><%End If%>

<%if objRS1("HepB") then%>
<li><b>Hepatitis B: </b><%=Request.Form("txtHepB")%>
 <br><br><%End If%>

<%if objRS1("HepB2") then%>
<li><b>Hepatitis B vaccination #2: </b><%=Request.Form("txtHepB2")%>
<br><br><%End If%>

<%if objRS1("HepB3") then%>
<li><b>Hepatitis B vaccination #3: </b><%=Request.Form("txtHepB3")%>
<br><br><%End If%>

<%if objRS1("HepBBoost") then%>
<li><b>Hepatitis B booster: </b><%=Request.Form("txtHepBBoost")%>
 <br><br><%End If%>

<%if objRS1("Tetanus") then%>
<li><b>Diphtheria/tetanus/pertussis booster: </b><%=Request.Form("txtTetanus")%>
<br><br><%End If%>

<%if objRS1("TBTreat") then%>
<li><b>Latent TB Treatment: </b><%=Request.Form("txtTBTreat")%>
<br><br><%End If%>


<%if objRS1("Zoster") then%>
<li><b>Shingrix (Shingles Vaccine): </b><%=Request.Form("txtZoster")%>
<br><br><%End If%>	

<%if objRS1("VZV") then%>
<li><b>Varivax (VZV Vaccine): </b><%=Request.Form("txtvzv")%>
<br><br><%End If%>

<%if objRS1("VitD") then%>
<li><b>Vitamin D Deficiency: </b><%=Request.Form("txtVitD")%>
<br><br><%End If%>

<%if objRS1("Financial") then%>
<li><b>Financial Concerns: </b> <%=Request.Form("txtFinancial")%>
<br><br><%End If%>

<%if objRS1("MMR") then%>
<li><b>MMR: </b><%=Request.Form("txtMMR")%>
<br><br><%End If%>



<%if objRS1("Pneumovax") then%>
<li><b>Pneumovax: </b><%=Request.Form("txtPneumovax")%>
<br><br><%End If%>

<%if objRS1("Twinrix") then%>
<li>
<b>Twinrix: </b><%=Request.Form("txtTwinrix")%>
<br><br>
<%End If%>


<%if objRS1("TSpot") then%>
<li>
<b>T-Spot TB test: </b><%=Request.Form("txtTSpot")%>
<br><br>
<%End If%>

<%if objRS1("Prevnar") then%>
<li>
<b>Prevnar-13: </b><%=Request.Form("txtPrevnar")%>
<br><br>
<%End If%>

<%if objRS1("PPD") then%>
<li><b>Tuberculosis skin test - PPD: </b><%=Request.Form("txtPPD")%>
<br><br><%End If%>

<%if objRS1("Quantiferon") then%>
<li><b>Quantiferon: </b> <%=Request.Form("txtQuantiferon")%>
<br><br><%End If%>



<%if objRS1("24HrUr") then%>
<li><b>24 hour Urine collection: </b> <%=Request.Form("txt24HrUr")%>
<br><br><%End If%>



<%if objRS1("Mammo") then%>
<li><b>Mammogram: </b> <%=Request.Form("txtMammo")%>
<br><br><%End If%>



<%if objRS1("PAP") then%>
<li><b>Pap smear: </b> <%=Request.Form("txtPAP")%>
<br><br><%End If%>



<%if objRS1("DENTAL") then%>
<li><b>Dental clearance: </b> <%=Request.Form("txtDENTAL")%>
<br><br><%End If%>


<%if objRS1("IDConsult") then%>
<li><b>Infectious Disease Consultation: </b> <%=Request.Form("txtIDConsult")%>
<br><br><%End If%>

<%if objRS1("IRConsult") then%>
<li><b>Interventional Radiology Consultation: </b> <%=Request.Form("txtIRConsult")%>
<br><br><%End If%>

<%if objRS1("RenalConsult") then%>
<li><b>Renal Consultation: </b> <%=Request.Form("txtRenalConsult")%>
<br><br><%End If%>


<%if objRS1("TXNeph") then%>
<li><b>Transplant Nephrology Consultation: </b> <%=Request.Form("txtTXNeph")%>
<br><br><%End If%>


<%if objRS1("CardiacConsult") then%>
<li><b>Cardiology Consultation: </b> <%=Request.Form("txtCardiacConsult")%>
<br><br><%End If%>

<%if objRS1("Pulmonary") then%>
<li><b>Pulmonary Consultation: </b> <%=Request.Form("txtPulmonary")%>
<br><br><%End If%>

  <%if objRS1("RHeartCath") then%>
    <li>
      <b>Right Heart Cath: </b> <%=Request.Form("txtRHeartCath")%>
      <br>
        <br>
          <%End If%>  

<%if objRS1("Vascular") then%>
<li><b>Vascular Consultation: </b> <%=Request.Form("txtVascular")%>
<br><br><%End If%>



<%if objRS1("ChemDepend") then%>
<li><b>Chemical Dependency Evaluation: </b><%=Request.Form("txtChemDepend")%>
<br><br><%End If%>


<%if objRS1("IOP") then%>
<li><b>Intensive Outpatient Chemical Dependency Treatment: </b><%=Request.Form("txtIOP")%>
<br><br><%End If%>


<%if objRS1("OutptCD") then%>
<li><b>Outpatient Chemical Dependency treatment: </b><%=Request.Form("txtOutptCD")%>
<br><br><%End If%>

<%if objRS1("CDRelapsePrev") then%>
<li><b>Relapse Prevention Chemical Dependency treatment: </b><%=Request.Form("txtCDRelapsePrev")%> 
<br><br><%End If%>

<%if objRS1("CDatLevel") then%>
<li><b>Chemical Dependency treatment at level determined by provider: </b><%=Request.Form("txtCDatLevel")%>
<br><br><%End If%>

<%if objRS1("Inptreat") then%>
<li><b>Inpatient Chemical Dependency Treatment: </b><%=Request.Form("txtInptreat")%>
<br><br><%End If%>

<%if objRS1("MaintIOP") then%>
<li><b>Maintain compliance with chemical dependency treatment: </b><%=Request.Form("txtMaintIOP")%>
<br><br><%End If%>

<%if objRS1("MaintOCD") then%>
<li><b>Maintain active participation with your Outpatient Chemical Dependency treatment: </b><%=Request.Form("txtMaintOCD")%>
<br><br><%End If%>


<%if objRS1("MaintPsych") then%>
<li><b>Maintain Psychiatric Treatment: </b><%=Request.Form("txtMaintPsych")%>
<br><br><%End If%>


<%if objRS1("MinNarcotic") then%>
<li><b>Minimize Narcotic Use: </b><%=Request.Form("txtMinNarcotic")%>
<br><br><%End If%>


<%if objRS1("MaintCommRecovery") then%>
<li><b>Maintain active participation in Community Recovery.</b><%=Request.Form("txtMaintCommRecovery")%>
<br><br><%End If%>

<%if objRS1("Methadone") then%>
<li><b>Methadone Maintenance: </b><%=Request.Form("txtMethadone")%>
<br><br><%End If%>


<%if objRS1("CommunityRecovery") then%>
<li><b>Community Recovery Participation: </b><%=Request.Form("txtCommunityRecovery")%>
<br><br><%End If%>

<%if objRS1("CareSupport") then%>
<li><b>Lack of Consistent Care Support:</b> <%=Request.Form("txtCareSupport")%>
<br><br><%End If%>


<%if objRS1("CarePlan") then%>
<li><b>Care Plan:</b> <%=Request.Form("txtCarePlan")%>
<br><br><%End If%>

<%if objRS1("AdvanceDirective") then%>
<li><b>Advance Directives: </b><%=Request.Form("txtAdvanceDirective")%>
<br><br><%End If%>

<%if objRS1("Psych") then%>
<li><b>Psychiatric Evaluation: </b><%=Request.Form("txtPsych")%>
<br><br><%End If%>


<%if objRS1("PsychTreat") then%>
<li><b>Psychiatric Treatment: </b><%=Request.Form("txtPsychTreat")%>
<br><br><%End If%>

<%if objRS1("ReleaseInfo") then%>
<li><b>Consent for Release of Information: </b><%=Request.Form("txtReleaseInfo")%>
<br><br><%End If%>

<%if objRS1("WeightGain") then%>
<li><b>Weight Issue: </b><%=Request.Form("txtWeightGain")%>
<br><br><%End If%>

<%if objRS1("WeightLoss") then%>
<li><b>Weight Issue: </b><%=Request.Form("txtWeightLoss")%>
<br><br><%End If%>


<%if objRS1("NoSmoking") then%>
<li><b>Abstain from smoking. </b><%=Request.Form("txtNoSmoking")%>
<br><br><%End If%>

<%if objRS1("ContinueNoSmoking") then%>
<li><b>Maintain Abstinence from Smoking: </b><%=Request.Form("txtContinueNoSmoking")%>
<br><br><%End If%>

<%if objRS1("RecommNoSmoking") then%>
<li><b>Smoking Recommendations: </b><%=Request.Form("txtRecommNoSmoking")%>
<br><br><%End If%>


<%if objRS1("Pain") then%>
<li><b>Pain Consultation: </b><%=Request.Form("txtPain")%>
<br><br><%End If%>

<%if objRS1("PainDone") then%>
<li><b>Pain Consult Recommendations: </b><%=Request.Form("txtPainDone")%>
<br><br><%End If%>

<%if objRS1("EstPain") then%>
<li><b>Establish Pain Management Care: </b><%=Request.Form("txtEstPain")%>
<br><br><%End If%>

<%if objRS1("SW") then%>
<li><b>Social work follow-up: </b> <%=Request.Form("txtSW")%>
<br><br><%End If%>

<%if objRS1("MedCompliance") then%>
<li><b>Compliance with Medications: </b> <%=Request.Form("txtMedCompliance")%>
<br><br><%End If%>

<%if objRS1("SCA") then%>
<li><b>Signed Contractual Agreement: </b> <%=Request.Form("txtSCA")%>
<br><br><%End If%>

<%if objRS1("UrineCotNic") then%>
<li><b>Urine Cotinine and Nicotine: </b> <%=Request.Form("txtUrineCotNic")%>
<br><br><%End If%>


<%if objRS1("ToxScreen") then%>
<li><b>Random Drug and Alcohol Screen: <u><i>Within 24 hours of receipt of this letter,</i></u></b> <%=Request.Form("txtToxScreen")%>
<br><br><%End If%>

<%if objRS1("SoberHome") then%>
<li><b>Sober Home Environment: </b> <%=Request.Form("txtSoberHome")%>
<br><br><%End If%>


<%if objRS1("EndocrineConsult") then%>
<li><b>Endocrine Consult: </b> <%=Request.Form("txtEndocrineConsult")%>
<br><br><%End If%>


<%if objRS1("GynConsult") then%>
<li><b>Gynecology Consult: </b> <%=Request.Form("txtGynConsult")%>
<br><br><%End If%>

<%if objRS1("UrineScreens") then%>
<li><b>Three Negative Urine Drug Screens: </b> <%=Request.Form("txtUrineScreens")%>
<br><br><%End If%>

<%if Len(objRS1("CONSULT"))>0 then%>
<li><b><%=objRS1("CONSULT")%> Consultation: </b> <%=Request.Form("txtCONSULT")%>
<br><br><%End If%>

<%if Len(objRS1("CONSULT2"))>0 then%>
<li><b><%=objRS1("CONSULT2")%> Consultation: </b> <%=Request.Form("txtCONSULT2")%>
<br><br><%End If%>

<%if Len(objRS1("CONSULT3"))>0 then%>
<li><b><%=objRS1("CONSULT3")%> Consultation: </b> <%=Request.Form("txtCONSULT3")%>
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


<%else%>

<br>
<%if objRS1("LVOPP") then%>
<b>LVOPP Blood Draw:</b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtLVOPP" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>
<br><br><%End If%>

<%if objRS1("ABO") then%>
<b>ABO/blood typing:</b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtABO" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea> 
<br><br><%End If%>

<%if objRS1("AFP") then%>
<b>AFP Testing:</b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtAFP" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea> 
<br><br><%End If%>

<%if objRS1("ABDCT") then%>
<b>Abdominal CT: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtABDCT" > Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("ABDMRI") then%>
<b>Abdominal MRI: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtABDMRI" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("ABDUS") then%>
<b>Abdominal US: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtABDUS" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("AbdUSEnhanced") then%>
<b>Abdominal US Contrast Enhanced: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtAbdUSEnhanced" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("ChestCT") then%>
<b>Chest CT: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtChestCT" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>


<%if objRS1("CardiacCT") then%>
<b>Cardiac CT: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCardiacCT" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("CardiacMRI") then%>
<b>Cardiac MRI: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCardiacMRI" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("PFT") then%>
<b>Pulmonary Function Testing: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPFT" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("BoneScan") then%>
<b>Bone Scan: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBoneScan" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>


<%if objRS1("CarotidDop") then%>
<b>Carotid Doppler: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCarotidDop" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("Anesthesia") then%>
<b>Pre-Anesthesia Consult: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtAnesthesia" >You have been referred to the Department of Anesthesiology for further evaluation. This department will be contacting you to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("Hematology") then%>
<b>Hematology Consult: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHematology" >You have been referred to the Department of Hematology for further evaluation. This department will be contacting you to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("Rheumatology") then%>
<b>Rheumatology Consult: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtRheumatology" >You have been referred to the Department of Rheumatology for further evaluation. This department will be contacting you to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("DDC") then%>
<b>Digestive Disease Center Consult: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtDDC" >You have been referred to the Digestive Disease Center for further evaluation. This department will be contacting you to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("ERCP") then%>
<b>ERCP: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtERCP" >You have been referred to the Digestive Disease Center for further evaluation. This department will be contacting you to schedule this appointment. </textarea> 
<br><br><%End If%>


<%if objRS1("ChestXRay") then%>
<b>Chest X-Ray:</b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtChestXRay" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>


<%if objRS1("VagUS") then%>
<b>Transvaginal Ultrasound: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtVagUS" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("HeadCT") then%>
<b>CT of the head: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHeadCT" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("HeadMRI") then%>
<b>MRI of the head: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHeadMRI" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>




<%if objRS1("StressTest") then%>
<b>Cardiac Stress test: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtStressTest" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("CoronaryAngio") then%>
<b>Coronary Angiogram: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCoronaryAngio" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>


<%if objRS1("ABG") then%>
<b>Arterial Blood Gas: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtABG" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

<%if objRS1("FinClear") then%>
<b>Financial Clearance: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtFinClear" >This requires no action on your part. Our financial coordinators will be contacting your insurance for final authorization for liver transplant. We will notify you once this has been completed. </textarea> 
<br><br><%End If%>


<%if objRS1("EKG") then%>
<b>EKG: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtEKG" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>


 <%if objRS1("ECHOBubble") then%>
<b>Echo Bubble Study: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtECHOBubble" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>

 <%if objRS1("ECHO") then%>
<b>Echocardiogram: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtECHO" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. </textarea> 
<br><br><%End If%>


<%if objRS1("TXEdClass") then%>
<b>Transplant Education Class: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtTXEdClass" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("IDConsult") then%>
<b>Infectious Disease Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtIDConsult" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

<%if objRS1("IRConsult") then%>
<b>Interventional Radiology Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtIRConsult" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>


<%if objRS1("RenalConsult") then%>
<b>Renal Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtRenalConsult" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

<%if objRS1("TXNeph") then%>
<b>Transplant Nephrology Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtTXNeph" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>
<%if objRS1("CardiacConsult") then%>
<b>Cardiology Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCardiacConsult" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

<%if objRS1("CardiacFU") then%>
<b>Cardiology follow-up visit: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCardiacFU" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

<%if objRS1("EndocrineConsult") then%>
<b>Endocrine Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtEndocrineConsult" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>


<%if objRS1("GynConsult") then%>
<b>Gynecology Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtGynConsult" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

<%if objRS1("Pulmonary") then%>
<b>Pulmonary Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPulmonary" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

  <%if objRS1("RHeartCath") then%>
    <b>Right Heart Cath: </b>
    <br>
      <textarea style='font:10pt Arial' rows='2' cols='120' name="txtRHeartCath" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
      <br>
        <br>
          <%End If%> 


<%if objRS1("Vascular") then%>
<b>Vascular Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtVascular" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>


<%if objRS1("Nutrition") then%>
<b>Nutrition follow-up: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtNutrition" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>


<%if objRS1("SurgEval") then%>
<b>Surgeon's evaluation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtSurgEval" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>


<%if objRS1("PreOLT") then%>
<b>Pre-liver Transplant clinic: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPreOLT" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>

<%if objRS1("PreLTx") then%>
<b>Pre-liver Transplant clinic: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPreLTx" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>  
<br><br><%End If%>


<%if objRS1("USTIPS") then%>
<b>Ultrasound of TIPS: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtUSTIPS" >An ultrasound of your TIPS will be necessary as part of your medical testing. Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea> 
<br><br><%End If%>


<%if objRS1("EGD") then%>
<b>EGD: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtEGD" >Please have the results of this test faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>


<%if objRS1("COLON") then%>
<b>Colonoscopy: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCOLON" >Please have the results of this test faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>



<%if objRS1("DEXA") then%>
<b>Dexascan: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtDEXA" >Please have the results of this test faxed to your nurse coordinator at 206-598-5334.</textarea>
 <br><br><%End If%>



<%if objRS1("HepA") then%>
<b>Hepatitis A: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHepA" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("HepA2") then%>
<b>Hepatitis A vaccination #2: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHepA2" >You are currently due for the next shot in the vaccination series. Please contact your primary care physician and have them fax record of this to  206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("HepB") then%>
<b>Hepatitis B: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHepB" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at  206-598-5334.</textarea>
 <br><br><%End If%>

<%if objRS1("HepB2") then%>
<b>Hepatitis B vaccination #2: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHepB2" >You are currently due for the next shot in the vaccination series. Please contact your primary care physician and have them fax record of this to 206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("HepB3") then%>
<b>Hepatitis B vaccination #3: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHepB3" >You are currently due for the next shot in the vaccination series. Please contact your primary care physician and have them fax record of this to 206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("HepBBoost") then%>
<b>Hepatitis B booster: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHepBBoost" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
 <br><br><%End If%>

<%if objRS1("DTAP") then%>
<b>DTap Vaccination: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtDTap" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
 <br><br><%End If%>

<%if objRS1("SCCAOncology") then%>
<b>SCCA Oncology Consult: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtSCCAOncology" >You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
 <br><br><%End If%>

<%if objRS1("Tetanus") then%>
<b>Diphtheria/tetanus/pertussis booster: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtTetanus" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("TBTreat") then%>
<b>Latent TB Treatment: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtTBTreat" >You must complete 30 days of treatment prior to listing. Please work with the Solid Organ Infectious Disease Coordinator to initiate this process. Her contact is 206-598-0468.</textarea>
<br><br><%End If%>


<%if objRS1("Zoster") then%>
<b>Singrix (Shingles Vaccine): </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtZoster" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("VZV") then%>
<b>Varivax (VZV Vaccine): </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtvzv" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>	

<%if objRS1("VitD") then%>
<b>Vitamin D Deficiency: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtvitD" >You laboratory results have identified a Vitamin D deficiency.  Please contact your primary care physician for treatment.</textarea>
<br><br><%End If%>
	

<%if objRS1("Financial") then%>
<b>Financial Concerns: </b><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtFinancial" >Your current medical insurance is adequate to cover all anticipated costs related to transplantation at this time, however, the committee has concerns about future financial burdens you would incur after transplant. Please contact the UWMC Financial Coordinator at 206-598-6083 to discuss this concern.</textarea>
<br><br><%End If%>

<%if objRS1("MMR") then%>
<b>MMR: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtMMR" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>

	<%if objRS1("Influenza") then%>
		<b>Influenza (Flu Vaccine): </b>
		<br>
			<textarea style='font:10pt Arial' rows=2 cols=120 name="txtInfluenza" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
			<br>
				<br>
					<%End If%>

<%if objRS1("Pneumovax") then%>
<b>Pneumovax: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPneumovax" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("Twinrix") then%>
<b>Twinrix: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtTwinrix" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br>
<%End If%>

<%if objRS1("TSpot") then%>
<b>T-Spot TB test: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtTSpot" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>
<br><br>
<%End If%>


<%if objRS1("Prevnar") then%>

<b>Prevnar-13: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPrevnar" >Please have documentation of this vaccine's administration faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br>
<%End If%>

<%if objRS1("PPD") then%>
<b>Tuberculosis skin test - PPD: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPPD" >Please have the results of this test faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>

<%if objRS1("Quantiferon") then%>
<b>Quantiferon: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtQuantiferon" >Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment.</textarea>
<br><br><%End If%>



<%if objRS1("24HrUr") then%>
<b>24 hour Urine collection: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txt24HrUr" >Please have the results of this test faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>



<%if objRS1("Mammo") then%>
<b>Mammogram: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtMammo" >Please have the results of this test faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>



<%if objRS1("PAP") then%>
<b>Pap smear: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPAP" >Please have the results of this test faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>



<%if objRS1("DENTAL") then%>
<b>Dental clearance: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtDental" >Please have this clearance faxed to your nurse coordinator at 206-598-5334.</textarea>
<br><br><%End If%>






<%if objRS1("ChemDepend") then%>
<b>Chemical Dependency Evaluation: </b><br><textarea style='font:10pt Arial' rows=12 cols=120 name="txtChemDepend" >Obtain a thorough chemical dependency treatment evaluation at a state-certified chemical dependency treatment center in your community. Please take this letter with you to the appointment so that the provider can see the following instructions:

<b>This evaluation should include a thorough substance use history, the results of any diagnostic testing ( i.e. MAST, SASSI, or such similar instruments) and a narrative outline of the patient's ASAM Patient Placement Criteria; Dimensions 1 through 6. If treatment is recommended, the documentation should also include a Treatment Plan and/or Intake Summary, and subsequent Monthly Status Reports. Any Transfer or Discharge Summaries should also be released when applicable, as well as any toxicology screening results. </b>

Please keep a current Release of Information so that the treatment center can send the requested documentation, or communicate with your transplant social worker by telephone, fax, or mail, as appropriate. <b><u> You will be expected to maintain compliance with any treatment recommendations.</u></b></textarea>
<br><br><%End If%>


<%if objRS1("IOP") then%>
<b>Intensive Outpatient Chemical Dependency Treatment: </b><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtIOP" >Enroll in an Intensive Outpatient chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a Consent to Obtain Information or Release of Information form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b></textarea>
<br><br><%End If%>


<%if objRS1("OutptCD") then%>
<b>Outpatient Chemical Dependency treatment: </b><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtOutptCD" >Enroll in an Outpatient chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> </textarea>
<br><br><%End If%>

<%if objRS1("CDRelapsePrev") then%>
<b>Relapse Prevention Chemical Dependency treatment: </b><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtCDRelapsePrev" >Enroll in a Relapse Prevention chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> </textarea>
<br><br><%End If%>

<%if objRS1("CDatLevel") then%>
<b>Chemical Dependency treatment at level determined by provider: </b><br><textarea style='font:10pt Arial' rows=5 cols=120 name="txtCDatLevel" >Enroll in a chemical dependency treatment at the level determined by the provider. This might include Intensive Outpatient, Outpatient or Relapse Prevention treatment. This type of treatment must be in a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b></textarea> 
<br><br><%End If%>

<%if objRS1("Inptreat") then%>
<b>Inpatient Chemical Dependency Treatment: </b><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtInptreat" >Enroll in Inpatient chemical dependency treatment in a state-certified chemical dependency treatment facility. You will need to sign a Consent to Obtain Information or Release of Information form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course.</b> </textarea>
<br><br><%End If%>

<%if objRS1("MaintIOP") then%>
<b>Maintain compliance with chemical dependency treatment: </b><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtMaintIOP" > You must continue to maintain in chemical dependency treatment. You will be expected to maintain strict compliance with the guidelines of your treatment facility. You will be expected to attend treatment regularly, and eventually complete the treatment course.</textarea>
<br><br><%End If%>

<%if objRS1("MaintOCD") then%>
<b>Maintain active participation with your Outpatient Chemical Dependency treatment: </b><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtMaintOCD" > We will continue to monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course.</b></textarea>
<br><br><%End If%>


<%if objRS1("MaintPsych") then%>
<b>Maintain Psychiatric treatment: </b><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtMaintPsych" > Maintain ongoing psychiatric treatment in your community. This type of intervention may help maintain your current psychological stability and consequently improve your ability to focus on building the emotional reserves needed to focus on the transplant process.</textarea>
<br><br><%End If%>

<%if objRS1("MinNarcotic") then%>
<b>Minimize Narcotic Use: </b><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtMinNarcotic" > Work with your local pain treatment clinic or pain management specialist to minimize your narcotic use. Remain in compliance with their pain management protocol and/or medication regime.</textarea>
<br><br><%End If%>


<%if objRS1("MaintCommRecovery") then%>
<b>Maintain active participation in Community Recovery.</b><br><textarea style='font:10pt Arial' rows=5 cols=120 name="txtMaintCommRecovery" > <u>Please continue to provide documentation</u> of a minimum of <u>twice weekly</u> attendance using the enclosed Attendance Verification Logs. Use one form for each month and return the form to your social worker by the 10th of the following month. Contact your social worker when you no longer have logs and need additional paperwork. <b><i>The transplant program will continue to monitor your attendance until you receive a transplant.</b></i></textarea>
<br><br><%End If%>


<%if objRS1("Methadone") then%>
<b>Methadone Maintenance: </b><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtMethadone" >Enroll in a structured Methadone Maintenance Treatment program at a state-certified chemical dependency treatment facility. You will need to sign a <i>Consent to Obtain Information or Release of Information</i> form so that the UWMC can monitor your participation and completion of the treatment program. <b>You will be expected to attend treatment regularly, remain compliant with treatment recommendations, and to eventually complete the treatment course. </b> </textarea>
<br><br><%End If%>


<%if objRS1("CommunityRecovery") then%>
<b>Community Recovery Participation: </b><br><textarea style='font:10pt Arial' rows=7 cols=120 name="txtCommunityRecovery" >Regardless of any treatment recommendations, or treatment plan, <b>regular participation in community-based recovery support groups</b> (such as Alcoholics Anonymous and/or Narcotics Anonymous) will help build your clean and sober support system and decrease your risk of relapse. Please provide documentation of a minimum of <u>twice weekly</u> attendance using the enclosed Attendance Verification Logs. Use one form for each month and return the form to your social worker by the 10th of the following month. Contact your Social worker when you no longer have logs and need additional paperwork. <b><i>The transplant program will continue to monitor your attendance until you receive a transplant. </b></i> </textarea>
<br><br><%End If%>


<%if objRS1("CareSupport") then%>
<b>Lack of Consistent Care Support:</b><br><textarea style='font:10pt Arial' rows=6 cols=120 name="txtCareSupport" > Caregivers will need to be available 24 hours a day to help with many tasks, including helping drive to and from appointments, helping with house care needs, assisting with medication and medical care, and being available to assist if the patient becomes ill. Liver transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs.</textarea>
<br><br><%End If%>

<%if objRS1("CarePlan") then%>
<b>Care Plan:</b><br><textarea style='font:10pt Arial' rows=6 cols=120 name="txtCarePlan" > Provide a list of family members and/or friends whom you regard as potential caregivers, including their names, relationship to you, their role in your care, addresses, and telephone numbers. Your caregivers will need to participate in pre-discharge teaching, provide you continuous caregiver support after discharge in the Seattle area, and transport and escort you to multiple medical appointments before and after the surgery. This list will establish that you have a solid support system prior to any potential hospitalization. Please use the <b><i>Pre- and Post-Operative Care Plan </b></i>form given to you in your Social Work meeting. </textarea>
<br><br><%End If%>

<%if objRS1("AdvanceDirective") then%>
<b>Advance Directives: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtAdvanceDirective" >Return a copy of your <b><i>Power of Attorney for Health Care and your Advanced Directive </i>("Living Will").</b> You should retain a copy and give the original to your designated Attorney-in-Fact.</textarea>
<br><br><%End If%>

<%if objRS1("Psych") then%>
<b>Psychiatric Evaluation: </b><br><textarea style='font:10pt Arial' rows=13 cols=120 name="txtPsych" >Obtain a current <b> Psychiatric Evaluation </b>from a licensed Psychiatrist. This evaluation is needed in order to determine clarity of diagnosis, medication need, and baseline emotional stability. You may contact a Psychiatrist in your community for this consultation. Please take this letter with you to your appointment so that the provider can see the following instructions: <b>This evaluation should include the standard assessment of a patient's present and historical psychiatric/psychological state and biopsychosocial formulation that also addresses any psychiatric/psychological risk for the patient going through a complex experience, such as transplant. This would include the standard sections of a psychiatric evaluation: 
History of Present Illness, Past Psychiatric History, Family Psychiatric History, Social History, Assessment of Current Medical Illness, Current Medications, Allergies, Comprehensive Mental Status Examination, Assessment, Psychiatric Axis Diagnosis (including GAF), and Recommendations. </b> 

Please sign a release with this provider to have the records sent to the UWMC in care of your Transplant Coordinator. <b> You would be expected to follow through with any recommendations made by this provider. </b> </textarea>
<br><br><%End If%>


<%if objRS1("PsychTreat") then%>
<b>Psychiatric Treatment: </b><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtPsychTreat" >Establish and continually participate in regularly scheduled psychiatric treatment in your community if indicated through your psychiatric evaluation. This type of intervention may help maintain your current psychological stability and consequently improve your ability to focus on building the emotional reserves needed to focus on the transplant process. You can ask your current provider for a referral. </textarea>
<br><br><%End If%>

<%if objRS1("ReleaseInfo") then%>
<b>Consent for Release of Information: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtReleaseInfo" >Please sign and return the enclosed Consent to Obtain Information in order for us to access records of previous or ongoing treatment from your other healthcare providers.</textarea>
<br><br><%End If%>


<%if objRS1("NoSmoking") then%>
<b>Abstain from smoking. </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtNoSmoking" >You may contact your primary care provider if you need assistance with a smoking cessation program. You may also contact the<i> Tobacco Quit Line </i>at 1-877-270-7867.</textarea>
<br><br><%End If%>

<%if objRS1("ContinueNoSmoking") then%>
<b>Maintain Abstinence from Smoking: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtContinueNoSmoking" >Maintain abstinence from smoking and using any form of nicotine products. </textarea>
<br><br><%End If%>

<%if objRS1("RecommNoSmoking") then%>
<b>Smoking Recommendations: </b><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtRecommNoSmoking" >We strongly recommend that you abstain from smoking and maintain abstinence from any form of nicotine use. You may contact your primary care provider if you need assistance with a smoking cessation program. You may also contact the <i>Tobacco Quit Line </i>at 1-877-270-7867. </textarea>
<br><br><%End If%>

<%if objRS1("SoberHome") then%>
<b>Sober Home Environment: </b><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtSoberHome" >All alcohol should be removed from the home. This is part of maintaining a lifetime sober free strategy.</textarea>
<br><br><%End If%>

<%if objRS1("WeightGain") then%>
<b>Weight Issue: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtWeightGain" >Based on your low body mass index (BMI), you need to continue to achieve weight gain in order to maintain your candidacy for liver transplant.</textarea>  
<br><br><%End If%>

<%if objRS1("WeightLoss") then%>
<b>Weight Issue: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtWeightLoss" >Based on your high body mass index (BMI), you need to continue to achieve weight loss in order to maintain your candidacy for liver transplant.</textarea>  
<br><br><%End If%>

<%if objRS1("Pain") then%>
<b>Pain Consultation: </b><br><textarea style='font:10pt Arial' rows=5 cols=120 name="txtPain" >The Policy on Substance Use and Liver Transplant discourages the chronic use of narcotic pain medications. As a result, you must obtain a pain consultation with a local pain treatment clinic or pain management specialist in order to clarify your specific pain syndrome and need for ongoing narcotic pain medication. Within the evaluation, there must be clarification or justification of your use of pain medications. In addition, if you could utilize a non-narcotic form of pain control a plan for transition must be created and documentation sent to the UWMC in care of your Nurse Coordinator. </textarea>
<br><br><%End If%>

<%if objRS1("PainDone") then%>
<b>Pain Consult Recommendations: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtPainDone" >A pain consultation that was conducted has been reviewed by the Liver Transplant Committee. You are requested to follow through with all treatment recommendations prescribed by the evaluator. </textarea>
<br><br><%End If%>

<%if objRS1("EstPain") then%>
<b>Establish Pain Management Care: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtEstPain" >Establish care with a local pain treatment clinic or pain management specialist and remain in compliance with their pain management protocol and/or medication regime.</textarea>
<br><br><%End If%>

<%if objRS1("SW") then%>
<b>Social work follow-up: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtSW" > Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment. 
You will be asked to return with designated caregiver(s).</textarea>
<br><br><%End If%>



<%if objRS1("MedCompliance") then%>
<b>Compliance with Medications: </b><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtMedCompliance" > Life-long adherence with medications requires commitment and organization. Taking medications will be a lifelong endeavor. Non-adherence with medications can cause recurrence and/or worsening of your liver disease, loss of a transplanted graft and death. In the future, you will need to demonstrate strict adherence with your medications and medical regimes.</textarea>
<br><br><%End If%>


<%if objRS1("SCA") then%>
<b>Signed Contractual Agreement: </b><br><textarea style='font:10pt Arial' rows=6 cols=120 name="txtSCA" > We are in receipt of a signed Contractual Agreement to participate in Intensive Outpatient Chemical Dependency Treatment and Community Recovery. Although your medical condition may prohibit you from participating in these obligations now, you will be expected to complete these requirements in the future. However, if your health condition improves prior to the liver transplant surgery, you will be expected to fulfill the contract agreement at that time.  If undergo liver transplant while engaged in chemical dependency treatment, you will be expected to return to treatment immediately after your recovery from a potential transplant.</textarea>
<br><br><%End If%>

<%if objRS1("UrineCotNic") then%>
<b>Urine Cotinine and Nicotine: </b><br><textarea style='font:10pt Arial' rows=6 cols=120 name="txtUrineCotNic" > You will need to demonstrate ongoing smoking cessation with urine cotinine and nicotine toxicology screens. Please contact your Primary Care Provider to submit to the monthly testing. Please have the results faxed <b>to the attention of the Transplant Nurse Coordinator at 206-598-5334.</b></textarea>
<br><br><%End If%>


<%if objRS1("UrineScreens") then%>
<b>Three Negative Urine Drug Screens: </b><br><textarea style='font:10pt Arial' rows=6 cols=120 name="txtUrineScreens" > You will need to have your local physician order urine drug screens for you. Please make sure the urine drug screen is a standard drug screen including alcohol and marijuana. You will need 3 consecutive negative drug screens over 3 months prior to re-referral.</textarea>
<br><br><%End If%>



<%if objRS1("ToxScreen") then%>
<b>Random Drug and Alcohol Screen: <u><i>Within 24 hours of receipt of this letter,</i></u></b><br><textarea style='font:10pt Arial' rows=11 cols=120 name="txtToxScreen" > please contact your Primary Care Provider or local medical laboratory and submit to the following tests:
<b>
<br>a. Alcohol Screen
<br>b. Cannabinoids (THC)
<br>c. Full Standard Drug Screen,Urine 
<br><br>Failure to undergo such a test will be interpreted the same as a positive test. As a result, you will not be considered for listing until six months following a negative follow-up test. 
<br><br>A lab is enclosed for your convenience. Have the lab fax the results to the attention of the <b>Transplant Nurse Coordinator at <%=objRS("Fax")%>.</b> 
<br><br>Please note: If you receive this letter on a weekend and are unable to contact your Primary Care Physician you must present to your local Emergency Department (with this note in hand) for your lab draw.
</b></textarea>
<br><br><%End If%>


<%if Len(objRS1("CONSULT"))>0 then%>
<b><%=objRS1("CONSULT")%> Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCONSULT" > You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

<%if Len(objRS1("CONSULT2"))>0 then%>
<b><%=objRS1("CONSULT2")%> Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCONSULT2" > You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>

<%if Len(objRS1("CONSULT3"))>0 then%>
<b><%=objRS1("CONSULT3")%> Consultation: </b><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCONSULT3" > You have been referred to this Department for further evaluation. This department will be contacting you to schedule this appointment.</textarea>
<br><br><%End If%>



<%if Len(objRS1("Bullet1"))>0 then%>
<b><%=objRS1("Bullet1")%>: </b> 
<%if objRS1("Bullet1PickList")="Dept will contact you" then response.write "You have been referred to the Department of "&objRS1("Bullet1")&" for further evaluation. This department will be contacting you to schedule this appointment."%>
<%if objRS1("Bullet1PickList")="Contact PCC" then response.write "Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment."%>
<%if objRS1("Bullet1PickList")="Fax to NC" then response.write "Please have the result of this test faxed to your nurse coordinator at 206-598-5334."%>

<%=objRS1("Bullet1Text")%>
<br><br><%End If%>

<%if Len(objRS1("Bullet2"))>0 then%>
<b><%=objRS1("Bullet2")%>: </b> 
<%if objRS1("Bullet2PickList")="Dept will contact you" then response.write "You have been referred to the Department of "&objRS1("Bullet2")&" for further evaluation. This department will be contacting you to schedule this appointment."%>
<%if objRS1("Bullet2PickList")="Contact PCC" then response.write "Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment."%>
<%if objRS1("Bullet2PickList")="Fax to NC" then response.write "Please have the result of this test faxed to your nurse coordinator at 206-598-5334."%>
<%=objRS1("Bullet2Text")%>
<br><br><%End If%>

<%if Len(objRS1("Bullet3"))>0 then%>
<b><%=objRS1("Bullet3")%>: </b> 
<%if objRS1("Bullet3PickList")="Dept will contact you" then response.write "You have been referred to the Department of "&objRS1("Bullet3")&" for further evaluation. This department will be contacting you to schedule this appointment."%>
<%if objRS1("Bullet3PickList")="Contact PCC" then response.write "Please contact your Patient Care Coordinator at 206-598-6658 to schedule this appointment."%>
<%if objRS1("Bullet3PickList")="Fax to NC" then response.write "Please have the result of this test faxed to your nurse coordinator at 206-598-5334."%>
<%=objRS1("Bullet3Text")%>
<br><br><%End If%>

	
	
<%end if%>	