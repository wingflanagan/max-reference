// Long Term F/U list menu
var menuLt=new Array();
menuLt[0]="<a target=_top href=default.aspx?tab=ltfu&page=vbs/LTFU/HBIGList.asp>HBV List</a>"

// HCV Treatment list menu
var menuTreatHCV=new Array();
menuTreatHCV[0]="<a target=_top href=default.aspx?tab=treathcv&page=vbs/HCVTreatmt/HCVActiveTreatmtList.asp>Active Treated List</a>"
menuTreatHCV[1]="<a target=_top href=default.aspx?tab=treathcv&page=vbs/HCVTreatmt/HCVWaitingSVRList.asp>Waiting SVR List</a>"


// ID Review list menu
var menuIDReview=new Array();
menuIDReview[0]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewPreList.asp>Pre Transplant</a>"
menuIDReview[1]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewList.asp>Post Transplant</a>"
menuIDReview[2]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusList.asp>All Transplant Coronavirus</a>"
menuIDReview[3]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListCovidAb.asp>Post Transplant COVID Ab</a>"
menuIDReview[4]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusVaccinePre.asp>Pre Transplant COVID Vaccine</a>"
menuIDReview[5]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusVaccinePost.asp>Post Transplant COVID Vaccine</a>"
menuIDReview[6]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewBKList.asp>Post Transplant BKV</a>"
menuIDReview[7]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewCMVList.asp>Post Transplant CMV Quant</a>"
menuIDReview[8]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewNorovirusList.asp>Post Transplant Norovirus</a>"
menuIDReview[9]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewLungRVIList.asp>Post Transplant Lung RVI</a>"
menuIDReview[10]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewEBList.asp>Post Transplant EBV</a>"
//menuIDReview[3]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListPreemptiveCMV.asp>Preemptive CMV</a>"
//menuIDReview[4]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListTreatedCMV.asp>Treatment CMV</a>"
//menuIDReview[5]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListPreemptiveEBV.asp>EBV D+R- List</a>"
menuIDReview[11]="<a target=_top href=default.aspx?tab=inf&page=EBVPreempList.aspx>EBV D+R- List</a>"
menuIDReview[12]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListPreTxTB.asp>PreLiver TB List</a>"
menuIDReview[13]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorLiver.asp>Liver High Risk List</a>"
menuIDReview[14]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorKP.asp>KP High Risk List</a>"
menuIDReview[15]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorLung.asp>Lung High Risk List</a>"
menuIDReview[16]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorHeart.asp>Heart High Risk List</a>"
menuIDReview[17]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorAll.asp>All High Risk List</a>"
menuIDReview[18]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListStrongyloides.asp>Strongyloides List</a>"
menuIDReview[19]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewTxDonorStatus.asp>Donor/Rec CMV&EBV Status</a>"
menuIDReview[20]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewVaccineFU.asp>Flu Study</a>"
menuIDReview[21]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewCOVIDVaccineFU.asp>Moderna Study</a>"

// Immuno Review list menu
var menuImmunReview=new Array();
menuImmunReview[0]="<a target=_top href=default.aspx?tab=immun&page=immunosupList.aspx_list=liver>Liver Review List</a>"
menuImmunReview[1]="<a target=_top href=default.aspx?tab=immun&page=immunosupList.aspx_list=kp>KP Review List</a>"
menuImmunReview[2]="<a target=_top href=default.aspx?tab=immun&page=vbs/reports/listJStentPlan.asp>J-Stent Removal List</a>"

// InPatients list menu
var menuInPatient=new Array();
menuInPatient[0]="<a target=_top href=default.aspx?tab=inpat&page=vbs/inPatient/lists.asp>All Post-Tx</a>"
menuInPatient[1]="<a target=_top href=default.aspx?tab=inpat&page=inpatients.aspx>Liver Inpatients</a>"
menuInPatient[2]="<a target=_top href=default.aspx?tab=inpat&page=inpatientsKP.aspx>KP Inpatients</a>"

// Tests menu
var menuTests=new Array();
menuTests[0]="<a target=_top href=default.aspx?tab=tests&page=vbs/patient/listTestSchedulor.asp>Schedule</a>"
menuTests[1]="<a target=_top href=default.aspx?tab=tests&page=vbs/patient/listTestFinReq.asp>Fin Response</a>"
menuTests[2]="<a target=_top href=default.aspx?tab=tests&page=vbs/pre-tx/toxicologyList.asp>Toxicology</a>"

// Tissue menu
var menuTissue=new Array();
menuTissue[0]="<a target=_top href=default.aspx?tab=tis&page=vbs/research/BiospecimenList.asp>Biospecimen Repository</a>"
//menuTissue[1]="<a target=_top href=default.aspx?tab=tis&page=vbs/research/NIDAList.asp>Liver Tissue Repository</a>"


// Reasearch menu
var menuResearch=new Array();
menuResearch[0]="<a target=_top href=default.aspx?tab=rsrch&MRN=" + MRN + "&page=vbs/research/research.asp&ID=" + ID + ">Participation</a>"
menuResearch[1]="<a target=_top href=default.aspx?tab=rsrch&MRN=" + MRN + "&page=vbs/research/BioSpecimenPatient.asp&ID=" + ID + ">Biospecimen</a>"
//menuResearch[2]="<a target=_top href=default.aspx?tab=rsrch&MRN=" + MRN + "&page=vbs/research/NIDA.asp&ID=" + ID + ">Liver Tissue</a>"


// Committee Agenda menu
var menuSCA=new Array();
menuSCA[0]="<a target=_top href=default.aspx?tab=SCA&page=vbs/LSCAgenda.asp>Liver Conference</a>"
menuSCA[1]="<a target=_top href=default.aspx?tab=SCA&page=vbs/reports/LiverCommitteeMinutes.asp>Liver Conference Minutes</a>"
menuSCA[2]="<a target=_top href=default.aspx?tab=SCA&page=vbs/reports/LLDCommitteeMinutes.asp>Liver Donor Conference Minutes</a>"
menuSCA[3]="<a target=_top href=default.aspx?tab=SCA&page=vbs/KSCAgenda.asp>KP Conference</a>"
menuSCA[4]="<a target=_top href=default.aspx?tab=SCA&page=vbs/reports/KPCommitteeMinutes.asp>KP Conference Minutes</a>"
menuSCA[5]="<a target=_top href=default.aspx?tab=SCA&page=vbs/RadiologyConfAgenda.asp>Radiology Conference</a>"
menuSCA[6]="<a target=_top href=default.aspx?tab=SCA&page=vbs/LiverTumorBoard.asp>Liver Tumor Board</a>"
menuSCA[7]="<a target=_top href=default.aspx?tab=SCA&page=vbs/LWUPAgenda.asp>Pre-Liver W/U Book</a>"
menuSCA[8]="<a target=_top href=default.aspx?tab=SCA&page=vbs/reports/LiverFUForms.asp>Post-Liver F/U Forms</a>"

// Labs/Task Due menu
var menuRReqs=new Array();
menuRReqs[0]="<a target=_top href=default.aspx?tab=labs&page=taskReqs.aspx>Pre-Tx Lab/Task Req</a>"
menuRReqs[1]="<a target=_top href=default.aspx?tab=labs&page=labDue.aspx>Post-Tx Lab/Task Due</a>"


// On Call menu
var menuOnCall=new Array();
menuOnCall[0]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall.asp>On Call Lists</a>"
menuOnCall[1]="<a href=doc/Liver_Call_Process_3_2016.pdf target=_blank>Liver Protocol</a>"
menuOnCall[2]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/KPImportProtocol.asp>KP Import Protocol</a>"
menuOnCall[3]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/LImportProtocol.asp>Liver Import Protocol</a>"
menuOnCall[4]="<a href=doc/Fulminant_Liver_Listing_10_2014.pdf target=_blank>L Fulminant Listing</a>"
menuOnCall[5]="<a href=doc/ABOi_Liver_Call_Process_10_2014.pdf target=_blank>ABOi Liver Call Process</a>"
menuOnCall[6]="<a href=doc/CDC_High_Risk_Counseling.pdf target=_blank>CDC High Risk Counseling</a>"
menuOnCall[7]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/organDisposal.asp>Organ Disposal Procedure</a>"
menuOnCall[8]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/donorProtocol.asp>K Donor Protocol</a>"
menuOnCall[9]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/LLivingdonorProtocol.asp>L Living Donor Protocol</a>"
menuOnCall[10]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/KLivingdonorProtocol.asp>K Living Donor UNOS Reg</a>"
menuOnCall[11]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/KPumpingProtocol.asp>K Pumping-Import Protocol</a>"
menuOnCall[12]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/LCoverage.asp>Liver Tx Cross Coverage</a>"
menuOnCall[13]="<a target=_top href=default.aspx?tab=oncall&page=vbs/oncall/HospTransfer.asp>Hospital Transfers</a>"

// On Guidelines menu
var menuGuide=new Array();
menuGuide[0]="<a target=_top href=default.aspx?tab=guide&page=vbs/oncall/TxMedsGuidelines.asp>Tx Medication Handbook</a>"
menuGuide[1]="<a target=_top href=default.aspx?tab=guide&page=vbs/oncall/LiverABOGuidelines.asp>ABO Incomp. Liver Tx</a>"
menuGuide[2]="<a target=_top href=default.aspx?tab=guide&page=vbs/oncall/LiverLiveGuidelines.asp>Live Liver Donor Tx</a>"
menuGuide[3]="<a target=_top href=default.aspx?tab=guide&page=vbs/oncall/HIVTransplantGuidelines.asp>HIV Positive Tx</a>"
menuGuide[4]="<a target=_top href=default.aspx?tab=guide&page=vbs/oncall/HCVPostTransplantGuidelines.asp>HCV Post Tx</a>"

// Demographics menu
var menuDemog=new Array();
menuDemog[0]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/patient/summary.asp&ID=" + ID + ">Summary</a>"
menuDemog[1]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/patient/demographic.asp&ID=" + ID + ">Detail</a>"
menuDemog[2]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/patient/emergency.asp&ID=" + ID + ">Emergency Contacts</a>"
menuDemog[3]="<a href=" + mscapej + "demographic/demographics.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Infectious Disease menu
var menuInfp=new Array();
menuInfp[0]="<a target=_top href=default.aspx?tab=infp&MRN=" + MRN + "&page=vbs/ID/InfectiousDisease.asp&ID=" + ID + ">Assessment</a>"
menuInfp[1]="<a target=_top href=default.aspx?tab=infp&MRN=" + MRN + "&page=vbs/ID/MDConfirmation.asp&ID=" + ID + ">MD Confirmation</a>"
//menuInfp[2]="<a target=_top href=default.aspx?tab=infp&MRN=" + MRN + "&page=vbs/ID/CMVResults.asp&ID=" + ID + ">CMV Reviews</a>"
menuInfp[3]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewPreList.asp>Pre Transplant List</a>"
menuInfp[4]="<a target=_top href=default.aspx?tab=inf&page=vbs/patient/IDReviewList.asp>Post Transplant List</a>"
//menuInfp[5]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListPreemptiveCMV.asp>Preemptive CMV List</a>"
//menuInfp[6]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListTreatedCMV.asp>Treatment CMV List</a>"
//menuInfp[7]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListPreemptiveEBV.asp>EBV D+R- List</a>"
menuInfp[7]="<a target=_top href=default.aspx?tab=inf&page=EBVPreempList.aspx>EBV D+R- List</a>"
menuInfp[8]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/RecHRiskDonor.asp>High Risk List</a>"
menuInfp[9]="<a target=_top href=default.aspx?tab=inf&page=vbs/ID/ListStrongyloides.asp>Strongyloides List</a>"

// Immunizations menu
var menuImz=new Array();
menuImz[0]="<a target=_top href=default.aspx?tab=imz&MRN=" + MRN + "&page=vbs/patient/Immuniz.asp&ID=" + ID + ">Tx</a>"
menuImz[1]="<a href=" + mscapej + "immun/immun.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Insurance menu
var menuInsur=new Array();
menuInsur[0]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/patient/insurance1.asp&ID=" + ID + ">Primary</a>"
menuInsur[1]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/patient/insurance2.asp&ID=" + ID + ">Secondary</a>"
menuInsur[2]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/patient/insurance3.asp&ID=" + ID + ">Tertiary</a>"
menuInsur[3]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/patient/insurance4.asp&ID=" + ID + ">Quaternary</a>"
menuInsur[4]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/patient/insmaintain.asp&ID=" + ID + ">Maintenance</a>"
menuInsur[5]="<a href=" + mscapej + "coverage/patientCoverage.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Providers menu
var menuProv=new Array();
menuProv[0]="<a target=_top href=default.aspx?tab=prov&MRN=" + MRN + "&page=vbs/patient/providers.asp&ID=" + ID + ">Tx</a>"
menuProv[1]="<a href=" + mscapej + "provider/provider.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Long Term F/U pat menu
var menuLtfu=new Array();
menuLtfu[0]="<a target=_top href=default.aspx?tab=ltfu&MRN=" + MRN + "&page=vbs/LTFU/HBIGPatient.asp&ID=" + ID + ">HBV Patient</a>"
menuLtfu[1]="<a target=_top href=default.aspx?tab=ltfu&page=vbs/LTFU/HBIGList.asp>HBV List</a>"

// Labs menu
var menuLabs=new Array();
menuLabs[0]="<a target=_top href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>Tx</a>"
menuLabs[1]="<a target=_top href=default.aspx?tab=labs&page=patLabDue.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>Lab/Task Due</a>"
menuLabs[2]="<a target=_top href=default.aspx?tab=labs&page=labDue.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>Lab/Task Due List</a>"
//menuLabs[3]="<a target=_top href=default.aspx?tab=labs&page=patLTFUKidney.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>KP Long Term</a>"
//menuLabs[4]="<a target=_top href=default.aspx?tab=labs&page=LTFUKidney.aspx>KP Long Term List</a>"
menuLabs[5]="<a href=" + mscapej + "lab/lab.jsp&personMRN=" + MRN + "&hospCode=U&type=fullList&module=_lab&jsp=labList&tab=lab target=mindscapeFrame>Mscape</a>"

// Record Requests menu
var menuReqs=new Array();
menuReqs[0]="<a target=_top href=default.aspx?tab=reqs&page=patRecReqs.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>Record Requested</a>"
menuReqs[1]="<a target=_top href=default.aspx?tab=reqs&page=recReqs.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>Record Request List</a>"

// Immunosup menu
var menuImmunp=new Array();
menuImmunp[0]="<a target=_top href=default.aspx?tab=immunp&page=immunosup.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>MD Review</a>"
menuImmunp[1]="<a target=_top href=default.aspx?tab=immun&page=immunosupList.aspx_list=liver>Liver Review List</a>"
menuImmunp[2]="<a target=_top href=default.aspx?tab=immun&page=immunosupList.aspx_list=kp>KP Review List</a>"
menuImmunp[3]="<a target=_top href=default.aspx?tab=immunp&MRN=" + MRN + "&page=vbs/patient/dsa.asp&ID=" + ID + ">DSA/AlloSure/Prospera</a>"
menuImmunp[4]="<a target=_top href=default.aspx?tab=immunp&MRN=" + MRN + "&page=vbs/reports/listJStentPlan.asp&ID=" + ID + ">J-Stent Removal List</a>"

// HCV Treatment menu
var menuHCV=new Array();
menuHCV[0]="<a target=_top href=default.aspx?tab=hcv&MRN=" + MRN + "&page=vbs/HCVTreatmt/plan.asp&ID=" + ID + ">Treatment Plan</a>"
menuHCV[1]="<a target=_top href=default.aspx?tab=hcv&page=HCVReview.aspx&MRN=" + MRN + "&ID=" + ID + "&app=>Labs Review</a>"
menuHCV[2]="<a target=_top href=default.aspx?tab=hcv&MRN=" + MRN + "&page=vbs/HCVTreatmt/visits.asp&ID=" + ID + ">Follow-up Visits</a>"
menuHCV[3]="<a target=_top href=default.aspx?tab=hcv&MRN=" + MRN + "&page=vbs/HCVTreatmt/history.asp&ID=" + ID + ">History - Reports</a>"

// Medications menu
var menuMeds=new Array();
menuMeds[0]="<a target=_top href=default.aspx?tab=med&MRN=" + MRN + "&page=vbs/patient/medication.asp&ID=" + ID + ">Tx</a>"
menuMeds[1]="<a target=_top href=default.aspx?tab=med&MRN=" + MRN + "&page=vbs/patient/medicationOther.asp&ID=" + ID + ">Tx Other</a>"
menuMeds[2]="<a href=" + mscapec + "all_meds+" + MRN + " target=mindscapeFrame>Mscape</a>"

// Radiology menu
var menuRad=new Array();
menuRad[0]="<a href=" + mscapej + "radiology/radiology.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"
menuRad[1]="<a target=_top href=default.aspx?tab=rad&MRN=" + MRN + "&page=vbs/patient/radiologyOutcome.asp&ID=" + ID + ">L Tx Conference</a>"
menuRad[2]="<a target=_top href=default.aspx?tab=rad&MRN=" + MRN + "&page=vbs/RadiologyConfAgenda.asp&ID=" + ID + ">Agenda</a>"

// Pathology menu
var menuPath=new Array();
menuPath[0]="<a href=" + mscapej + "pathology/pathology.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"
menuPath[1]="<a target=_top href=default.aspx?tab=biop&MRN=" + MRN + "&page=vbs/patient/biopsy.asp&ID=" + ID + ">Biopsy/UNOS Explant</a>"


// Pre-Tx menu
var menuPreTx=new Array();
menuPreTx[0]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/preTx.asp&ID=" + ID + ">Referrals</a>"
if(Referral.length>0){
  if(Donor.length>0){
    menuPreTx[1]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/currentMed.asp&Referral=" + Referral + "&ID=" + ID + ">Medical History</a>"    
    menuPreTx[2]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/labData.asp&Referral=" + Referral + "&ID=" + ID + ">Labs</a>"
    menuPreTx[3]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/studies.asp&Referral=" + Referral + "&ID=" + ID + ">Additional Studies</a>"
    menuPreTx[4]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/organMatch.asp&Referral=" + Referral + "&ID=" + ID + ">Organ Matching</a>"
    menuPreTx[5]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/patient/socialWork.asp&Referral=" + Referral + "&ID=" + ID + ">Social Work</a>"
    menuPreTx[6]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/preTxOutcome.asp&Referral=" + Referral + "&ID=" + ID + ">Tx Committee</a>"
    menuPreTx[7]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/surgeonEval.asp&Referral=" + Referral + "&ID=" + ID + ">Surgeon Evaluation</a>"
    menuPreTx[8]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/surgeonTalk.asp&Referral=" + Referral + "&ID=" + ID + ">Surgeon Talk</a>"
    menuPreTx[9]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/NKRActiv.asp&Referral=" + Referral + "&ID=" + ID + ">Donor Exchange</a>"
  }else{
    menuPreTx[1]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/currentMed.asp&Referral=" + Referral + "&ID=" + ID + ">Medical History</a>"
    menuPreTx[2]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/riskFactors.asp&Referral=" + Referral + "&ID=" + ID + ">Nursing Assessment</a>"
    menuPreTx[3]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/txHistory.asp&Referral=" + Referral + "&ID=" + ID + ">Transplant History</a>"
    menuPreTx[4]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/labData.asp&Referral=" + Referral + "&ID=" + ID + ">Labs</a>"
    menuPreTx[5]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/toxicology.asp&Referral=" + Referral + "&ID=" + ID + ">Toxicology</a>"
    menuPreTx[6]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/studies.asp&Referral=" + Referral + "&ID=" + ID + ">Additional Studies</a>"
    menuPreTx[7]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/organMatch.asp&Referral=" + Referral + "&ID=" + ID + ">Organ Matching</a>"
    menuPreTx[8]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/patient/socialWork.asp&Referral=" + Referral + "&ID=" + ID + ">Social Work</a>"
    menuPreTx[9]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/preTxOutcome.asp&Referral=" + Referral + "&ID=" + ID + ">Tx Committee</a>"
    menuPreTx[10]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/PreOpScore.asp&Referral=" + Referral + "&ID=" + ID + ">PreOp Risk Score</a>"
    menuPreTx[11]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/surgeonEval.asp&Referral=" + Referral + "&ID=" + ID + ">Surgeon Evaluation</a>"
    menuPreTx[12]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/surgeonTalk.asp&Referral=" + Referral + "&ID=" + ID + ">Surgeon Talk</a>"
    menuPreTx[13]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/donorAcceptCriteria.asp&Referral=" + Referral + "&ID=" + ID + ">Donor Criteria/Funct. Status</a>"
    menuPreTx[14]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/pre-tx/unosActiv.asp&Referral=" + Referral + "&ID=" + ID + ">UNOS Activation</a>"
    menuPreTx[15]="<a target=_top href=default.aspx?tab=pretx&page=unosTiediTCR.aspx&MRN=" + MRN + "&ID=" + ID + "&Referral=" + Referral + "&app=>UNOS Tiedi TCR</a>"
    menuPreTx[16]="<a target=_top href=default.aspx?tab=pretx&page=patTaskReqs.aspx&MRN=" + MRN + "&ID=" + ID + "&Referral=" + Referral + "&app=>Student Task Req</a>"
    }
}else{
  var preTxAlt="<a href=# onclick=\"alert('First select a Referral.');this.disabled=true\"><font color=grey>";
  if(Donor.length>0){
    menuPreTx[1]=preTxAlt + "Medical History</a>"
    menuPreTx[2]=preTxAlt + "Labs</a>"
    menuPreTx[3]=preTxAlt + "Additional Studies</a>"
    menuPreTx[4]=preTxAlt + "Organ Matching</a>"
    menuPreTx[5]=preTxAlt + "Social Work</a>"
    menuPreTx[6]=preTxAlt + "Tx Committee</a>"
    menuPreTx[7]=preTxAlt + "Surgeon Evaluation</a>"
    menuPreTx[8]=preTxAlt + "Surgeon Talk</a>"
    menuPreTx[9]=preTxAlt + "Donor Exchange</a>"
  }else{
    menuPreTx[1]=preTxAlt + "Medical History</a>"
    menuPreTx[2]=preTxAlt + "Nursing Assessment</a>"
    menuPreTx[3]=preTxAlt + "Transplant History</a>"
    menuPreTx[4]=preTxAlt + "Labs</a>"
    menuPreTx[5]=preTxAlt + "Toxicology</a>"
    menuPreTx[6]=preTxAlt + "Additional Studies</a>"
    menuPreTx[7]=preTxAlt + "Organ Matching</a>"
    menuPreTx[8]=preTxAlt + "Social Work</a>"
    menuPreTx[9]=preTxAlt + "Tx Committee</a>"
    menuPreTx[10]=preTxAlt + "PreOp Risk Score</a>"
    menuPreTx[11]=preTxAlt + "Surgeon Evaluation</a>"
    menuPreTx[12]=preTxAlt + "Surgeon Talk</a>"
    menuPreTx[13]=preTxAlt + "Donor Criteria/Funct. Status</a>"
    menuPreTx[14]=preTxAlt + "UNOS Activation</a>"
    menuPreTx[15]=preTxAlt + "UNOS Tiedi TCR</a>"
  }
}
// W/U Status menu
var menuWu=new Array();
menuWu[0]="<a target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/wustatus/workup.asp&ID=" + ID + ">Referrals</a>"
if(Referral.length>0){
  menuWu[1]="<a target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/wustatus/donorIntakeScreen.asp&Referral=" + Referral + "&ID=" + ID + ">Donor Candidate</a>"
  menuWu[2]="<a target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/wustatus/wuPerReferral.asp&Referral=" + Referral + "&ID=" + ID + ">Workflow</a>"
  menuWu[3]="<a target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/wustatus/donorFlow.asp&Referral=" + Referral + "&ID=" + ID + ">Flow Summary</a>"
}else{
  var wuAlt="<a href=# onclick=\"alert('First select a Referral.');this.disabled=true\"><font color=grey>";
  menuWu[1]=wuAlt + "Donor Candidate</a>"
  menuWu[2]=wuAlt + "Workflow</a>"
  menuWu[3]=wuAlt + "Flow Summary</a>"
}
// Procedures menu
var menuProc=new Array();
menuProc[0]="<a target=_top href=default.aspx?tab=proc&MRN=" + MRN + "&page=vbs/procedure/listofProc.asp&ID=" + ID + ">Tx</a>"
menuProc[1]="<a target=_top href=default.aspx?tab=proc&MRN=" + MRN + "&page=vbs/procedure/listofJStentProc.asp&ID=" + ID + ">J-Stent</a>"
menuProc[2]="<a href=" + mscapej + "procedure/procedure.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Visits menu
var menuVis=new Array();
menuVis[0]="<a target=_top href=default.aspx?tab=vis&MRN=" + MRN + "&page=vbs/inPatient/hospitalization.asp&ID=" + ID + ">Inpatient</a>"
menuVis[1]="<a target=_top href=default.aspx?tab=vis&MRN=" + MRN + "&page=vbs/follow-up/followup.asp&ID=" + ID + ">Follow-up</a>"


// Hospitalization for Donor only menu
var menuHosp=new Array();
menuHosp[0]="<a target=_top href=default.aspx?tab=hosp&MRN=" + MRN + "&page=vbs/inPatient/hospitalization.asp&ID=" + ID + "&Donor=1>Admission Dates</a>"
if(IPID.length>0){
menuHosp[1]="<a target=_top href=default.aspx?tab=hosp&MRN=" + MRN + "&page=vbs/inPatient/donorIPData.asp&ID=" + ID + "&Donor=1&IPID=" + IPID + ">Discharge Info</a>"
menuHosp[2]="<a target=_top href=default.aspx?tab=hosp&page=unosTiediLDR.aspx&MRN=" + MRN + "&Donor=1&ID=" + ID + "&IPID=" + IPID + ">UNOS Tiedi LDR</a>"
}else{
var fuAlt="<a href=# onclick=\"alert('First select an Admission Date.');this.disabled=true\"><font color=grey>";
menuHosp[1]=fuAlt + "Discharge Info</a>"
menuHosp[2]=fuAlt + "UNOS Tiedi LDR</a>"
}
// Follow-up menu
var menuFup=new Array();
menuFup[0]="<a target=_top href=default.aspx?tab=fup&MRN=" + MRN + "&page=vbs/follow-up/followup.asp&ID=" + ID + ">Follow-up Dates</a>"
if(VID.length>0){
//menuFup[1]="<a target=_top href=default.aspx?tab=fup&MRN=" + MRN + "&page=vbs/follow-up/vitalSigns.asp&ID=" + ID + "&VID=" + VID + ">Vitals & Complaints</a>"
menuFup[2]="<a target=_top href=default.aspx?tab=fup&MRN=" + MRN + "&page=vbs/follow-up/providerStatus.asp&ID=" + ID + "&VID=" + VID + ">UNOS Tiedi TRF</a>"
}else{
var fuAlt="<a href=# onclick=\"alert('First select a Visit Date.');this.disabled=true\"><font color=grey>";
  //menuFup[1]=fuAlt + "Vitals & Complaints</a>"
  menuFup[2]=fuAlt + "UNOS Tiedi TRF</a>"

}
menuFup[3]="<a target=_top href=default.aspx?tab=fup&MRN=" + MRN + "&page=vbs/follow-up/NCNotes.asp&ID=" + ID + "&VID=" + VID + ">NC Quick Notes</a>"
menuFup[4]="<a target=_top href=default.aspx?tab=fup&MRN=" + MRN + "&page=vbs/follow-up/LiverVisits.asp&ID=" + ID + "&VID=" + VID + ">Liver Visit Forms</a>"

// Donor Follow-up menu
var menuDFup=new Array();
menuDFup[0]="<a target=_top href=default.aspx?tab=dfup&MRN=" + MRN + "&page=vbs/follow-up/followup.asp&ID=" + ID + ">Visit Dates</a>"
if(VID.length>0){
  menuDFup[1]="<a target=_top href=default.aspx?tab=dfup&MRN=" + MRN + "&page=vbs/follow-up/donorClinical.asp&ID=" + ID + "&VID=" + VID + ">Clinical F/U</a>"
  menuDFup[2]="<a target=_top href=default.aspx?tab=dfup&MRN=" + MRN + "&page=vbs/nursing/nursing.asp&ID=" + ID + "&VID=" + VID + ">Nursing F/U</a>"
  menuDFup[3]="<a target=_top href=default.aspx?tab=dfup&MRN=" + MRN + "&page=vbs/follow-up/donorSocial.asp&ID=" + ID + "&VID=" + VID + ">IDA F/U</a>"
  menuDFup[4]="<a target=_top href=default.aspx?tab=dfup&MRN=" + MRN + "&page=vbs/follow-up/LDFTiedi.asp&ID=" + ID + "&VID=" + VID + ">UNOS Tiedi LDF</a>"
}else{
  var fuAlt="<a href=# onclick=\"alert('First select a Visit Date.');this.disabled=true\"><font color=grey>";
  menuDFup[1]=fuAlt + "Clinical F/U</a>"
  menuDFup[2]=fuAlt + "Nursing F/U</a>"
  menuDFup[3]=fuAlt + "IDA F/U</a>"
  menuDFup[4]=fuAlt + "UNOS Tiedi LDF</a>"
}

// Donor Transplant menu
var menuDTx=new Array();
menuDTx[0]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/transplant.asp&Donor=1&ID=" + ID+">Procedure</a>"
menuDTx[1]="<a target=_top href=default.aspx?tab=tx&page=unosTiediLDR.aspx&MRN=" + MRN + "&Donor=1&ID=" + ID + "&app=>UNOS Tiedi LDR</a>"


// HTN menu
var menuHtn=new Array();
menuHtn[0]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/system.asp&ID=" + ID + ">Review of System</a>"
menuHtn[1]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/history.asp&ID=" + ID + ">Past/Social History</a>"
menuHtn[2]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/medication.asp&ID=" + ID + ">Medication</a>"
menuHtn[3]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/physical.asp&ID=" + ID + ">Physical Exam</a>"
menuHtn[4]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/Labs.asp&ID=" + ID + ">Labs</a>"
menuHtn[5]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/Tests.asp&ID=" + ID + ">Tests</a>"
menuHtn[6]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/Plan.asp&ID=" + ID + ">Assessment/Plan</a>"
menuHtn[7]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/note.asp&ID=" + ID + ">Note</a>"
menuHtn[8]="<a target=_top href=default.aspx?tab=htn&MRN=" + MRN + "&page=vbs/HTN/consent.asp&ID=" + ID + ">Consent Form</a>"
menuHtn[9]="<a target=_top href=default.aspx?tab=htn&page=vbs/HTN/htnDatabase.asp target=_top>Patient List</a>"

// Renal menu
var menuRenal=new Array();
menuRenal[0]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/system.asp&ID=" + ID + ">Review of System</a>"
menuRenal[1]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/history.asp&ID=" + ID + ">Past/Social History</a>"
menuRenal[2]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/medication.asp&ID=" + ID + ">Medication</a>"
menuRenal[3]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/physical.asp&ID=" + ID + ">Physical Exam</a>"
menuRenal[4]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/Labs.asp&ID=" + ID + ">Labs</a>"
menuRenal[5]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/Tests.asp&ID=" + ID + ">Tests</a>"
menuRenal[6]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/Dialysis.asp&ID=" + ID + ">Dialysis</a>"
menuRenal[7]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/Plan.asp&ID=" + ID + ">Assessment/Plan</a>"
menuRenal[8]="<a target=_top href=default.aspx?tab=renal&MRN=" + MRN + "&page=vbs/Renal/note.asp&ID=" + ID + ">Note</a>"
menuRenal[9]="<a target=_top href=default.aspx?tab=renal&page=vbs/Renal/renalDatabase.asp target=_top>Patient List</a>"

// CKD menu
var menuCkd=new Array();
menuCkd[0]="<a target=_top href=default.aspx?tab=ckd&MRN=" + MRN + "&page=vbs/CKD/system.asp&ID=" + ID + ">Review of System</a>"
menuCkd[1]="<a target=_top href=default.aspx?tab=ckd&MRN=" + MRN + "&page=vbs/ID/InfectiousDisease.asp&ID=" + ID + ">Serology/Vaccination</a>"
menuCkd[2]="<a target=_top href=default.aspx?tab=ckd&MRN=" + MRN + "&page=vbs/Renal/medication.asp&ID=" + ID + ">Medication</a>"
menuCkd[3]="<a target=_top href=default.aspx?tab=ckd&MRN=" + MRN + "&page=vbs/CKD/physical.asp&ID=" + ID + ">Physical Exam</a>"
menuCkd[4]="<a target=_top href=default.aspx?tab=ckd&MRN=" + MRN + "&page=vbs/Renal/Labs.asp&ID=" + ID + ">Labs</a>"
menuCkd[7]="<a target=_top href=default.aspx?tab=ckd&MRN=" + MRN + "&page=vbs/CKD/Plan.asp&ID=" + ID + ">Assessment/Plan</a>"
menuCkd[8]="<a target=_top href=default.aspx?tab=ckd&MRN=" + MRN + "&page=vbs/CKD/note.asp&ID=" + ID + ">Note</a>"
menuCkd[9]="<a target=_top href=default.aspx?tab=ckd&page=vbs/CKD/CKDDatabase.asp target=_top>Patient List</a>"

// Transplant menu
var menuTx=new Array();
menuTx[0]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/transplant.asp&ID=" + ID + ">Transplant Dates</a>"
if(Tx.length>0){
  menuTx[1]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/logistic.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Logistic Data</a>"
  menuTx[2]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/donor.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Donor Data</a>"
  menuTx[3]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/backtable.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Backtable Data</a>"
  menuTx[4]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/organPreserv.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Organ Preservation</a>"
  menuTx[5]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/procedure.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Procedure Data</a>"
  menuTx[6]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/surgManagt.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Surgical Mgmt</a>"
  menuTx[7]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/storedVessel.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Stored Vessels Used</a>"
  menuTx[8]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/note.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Note</a>"
  menuTx[9]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/formLCNWFeedback.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">LCNW Feedback</a>"
  menuTx[10]="<a target=_top href=default.aspx?tab=tx&page=unosTiediTRR.aspx&MRN=" + MRN + "&ID=" + ID + "&Referral=" + Referral + "&Tx=" + Tx + "&app=>UNOS Tiedi TRR</a>"
}else{
  var txAlt="<a href=# onclick=\"alert('First select a Transplant Date.');this.disabled=true\"><font color=grey>";
  menuTx[1]=txAlt + "Logistic Data</a>"
  menuTx[2]=txAlt + "Donor Data</a>"
  menuTx[3]=txAlt + "Backtable Data</a>"
  menuTx[4]=txAlt + "Organ Preservation</a>"
  menuTx[5]=txAlt + "Procedure Data</a>"
  menuTx[6]=txAlt + "Surgical Mgmt</a>"
  menuTx[7]=txAlt + "Stored Vessels Used</a>"
  menuTx[8]=txAlt + "Note</a>"
  menuTx[9]=txAlt + "LCNW Feedback</a>"
  menuTx[10]=txAlt + "UNOS Tiedi TRR</a>"
}
// Tx Coordinator menu
var menuTxCoord=new Array();
menuTxCoord[0]="<a target=_top href=default.aspx?tab=txc&MRN=" + MRN + "&page=vbs/nursing/nursing.asp&ID=" + ID + ">Education</a>"
menuTxCoord[1]="<a target=_top href=default.aspx?tab=txc&MRN=" + MRN + "&page=vbs/nursing/regulation.asp&ID=" + ID + ">Regulation/Policy</a>"

// Transcripts menu
var menuNotes=new Array();
menuNotes[0]="<a target=_top href=default.aspx?tab=notes&page=notes.aspx&MRN=" + MRN + "&ID=" + ID + ">Tx Notes</a>"
menuNotes[1]="<a href=" + mscapej + "transcript/transcripts.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Reports menu
var menuRpt=new Array();
menuRpt[0]="<a target=_top href=default.aspx?tab=rpt&MRN=" + MRN + "&page=vbs/reports/patSelect.asp&ID=" + ID + ">Patient</a>"
menuRpt[1]="<a target=_top href=default.aspx?tab=rpt&page=vbs/reports/listSelect.asp target=_top>Patient List</a>"

// Admin menu
var menuAdmin=new Array();
menuAdmin[0]="<a target=_top href=default.aspx?tab=admin&page=users.aspx>Users</a>"
menuAdmin[1]="<a target=_top href=default.aspx?tab=admin&page=employees.aspx_app=>KPL Employees</a>"
menuAdmin[2]="<a target=_top href=default.aspx?tab=admin&page=employees.aspx_app=lung>Lung Employees</a>"
menuAdmin[3]="<a target=_top href=default.aspx?tab=admin&page=employees.aspx_app=heart>Heart Employees</a>"

var menuwidth='121px' //default menu width
var menubgcolor='white'  //menu bgcolor
var disappeardelay=250  //menu disappear speed onMouseout (in miliseconds)
var hidemenu_onclick="yes" //hide menu when user clicks within menu?

var ie4=document.all
var ns6=document.getElementById&&!document.all

if (ie4||ns6)
document.write('<div id="dropmenudiv" style="visibility:hidden;width:'+menuwidth+';background-color:'+menubgcolor+'" onMouseover="clearhidemenu()" onMouseout="dynamichide(event)"></div>')

function deactivate(){
  var aMenu = document.getElementById('aMenu');
  aMenu.style.font='8pt Arial';
  aMenu.style.fontWeight='bold';
  aMenu.style.color='purple';
}

function getposOffset(what, offsettype){
var totaloffset=(offsettype=="left")? what.offsetLeft : what.offsetTop;
var parentEl=what.offsetParent;
while (parentEl!=null){
totaloffset=(offsettype=="left")? totaloffset+parentEl.offsetLeft : totaloffset+parentEl.offsetTop;
parentEl=parentEl.offsetParent;
}
return totaloffset;
}

function showhide(obj, e, visible, hidden, menuwidth){
if (ie4||ns6)
dropmenuobj.style.left=dropmenuobj.style.top="-500px"
if (menuwidth!=""){
dropmenuobj.widthobj=dropmenuobj.style
dropmenuobj.widthobj.width=menuwidth
}
if (e.type=="click" && obj.visibility==hidden || e.type=="mouseover")
obj.visibility=visible
else if (e.type=="click")
obj.visibility=hidden
}

function iecompattest(){
return (document.compatMode && document.compatMode!="BackCompat")? document.documentElement : document.body
}

function clearbrowseredge(obj, whichedge){
var edgeoffset=0
if (whichedge=="rightedge"){
var windowedge=ie4 && !window.opera? iecompattest().scrollLeft+iecompattest().clientWidth-15 : window.pageXOffset+window.innerWidth-15
dropmenuobj.contentmeasure=dropmenuobj.offsetWidth
if (windowedge-dropmenuobj.x < dropmenuobj.contentmeasure)
edgeoffset=dropmenuobj.contentmeasure-obj.offsetWidth
}
else{
var topedge=ie4 && !window.opera? iecompattest().scrollTop : window.pageYOffset
var windowedge=ie4 && !window.opera? iecompattest().scrollTop+iecompattest().clientHeight-15 : window.pageYOffset+window.innerHeight-18
dropmenuobj.contentmeasure=dropmenuobj.offsetHeight
if (windowedge-dropmenuobj.y < dropmenuobj.contentmeasure){ //move up?
edgeoffset=dropmenuobj.contentmeasure+obj.offsetHeight
if ((dropmenuobj.y-topedge)<dropmenuobj.contentmeasure) //up no good either?
edgeoffset=dropmenuobj.y+obj.offsetHeight-topedge
}
}
return edgeoffset
}

function populatemenu(what){
if (ie4||ns6)
dropmenuobj.innerHTML=what.join("")
}

function dropdownmenu(obj, e, menucontents){
var menuwidth='121px'
if (window.event) event.cancelBubble=true
else if (e.stopPropagation) e.stopPropagation()
clearhidemenu()
dropmenuobj=document.getElementById? document.getElementById("dropmenudiv") : dropmenudiv
populatemenu(menucontents)
if (ie4||ns6){
showhide(dropmenuobj.style, e, "visible", "hidden", menuwidth)
dropmenuobj.x=getposOffset(obj, "left")
dropmenuobj.y=getposOffset(obj, "top")
dropmenuobj.style.left=dropmenuobj.x-clearbrowseredge(obj, "rightedge")+"px"
dropmenuobj.style.top=dropmenuobj.y-clearbrowseredge(obj, "bottomedge")+obj.offsetHeight+"px"
}
return clickreturnvalue()
}

function clickreturnvalue(){
if (ie4||ns6) return false
else return true
}

function contains_ns6(a, b) {
while (b.parentNode)
if ((b = b.parentNode) == a)
return true;
return false;
}

function dynamichide(e){
if (ie4&&!dropmenuobj.contains(e.toElement))
delayhidemenu()
else if (ns6&&e.currentTarget!= e.relatedTarget&& !contains_ns6(e.currentTarget, e.relatedTarget))
delayhidemenu()
}

function hidemenu(e){
if (typeof dropmenuobj!="undefined"){
if (ie4||ns6)
dropmenuobj.style.visibility="hidden"
}
}

function delayhidemenu(){
if (ie4||ns6)
delayhide=setTimeout("hidemenu()",disappeardelay)
}

function clearhidemenu(){
if (typeof delayhide!="undefined")
clearTimeout(delayhide)
}

if (hidemenu_onclick=="yes")
document.onclick=hidemenu