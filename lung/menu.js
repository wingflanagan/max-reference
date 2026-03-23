// Appointments menu
var menuAppt=new Array();
menuAppt[0]="<a target=_top href=default.aspx?tab=appts&page=lung/apptPreTx.aspx>Pre-Tx</a>"
menuAppt[1]="<a href=appts.aspx?process=1 target=mindscapeFrame>Post-Tx</a>"

// Guidelines menu
var menuGuide=new Array();
menuGuide[0]="<a href='doc/Acute Cellular and Chronic Rejection Guidelines.pdf' target=_blank>Acute Cellular and Chronic Rejection Guidelines</a>"
menuGuide[1]="<a href='doc/AMR Treatment Guidelines.pdf' target=_blank>AMR Treatment Guidelines</a>"
menuGuide[2]="<a href='doc/BAL Lab Orders.pdf' target=_blank>BAL Lab Orders</a>"
menuGuide[3]="<a href='doc/CDC High-Risk Counseling and Consent.pdf' target=_blank>CDC High-Risk Counseling and Consent</a>"
menuGuide[4]="<a href='doc/Coronary Artery Disease Evaluation.pdf' target=_blank>Coronary Artery Disease Evaluation</a>"
menuGuide[5]="<a href='doc/Herpes Virus Prophylaxis and Mgmt Guidelines.pdf' target=_blank>Herpes Virus Prophylaxis and Mgmt Guidelines</a>"
menuGuide[6]="<a href='doc/Inpatient Transplant Evaluation Guidelines.pdf' target=_blank>Inpatient Transplant Evaluation Guidelines</a>"
menuGuide[7]="<a href='doc/Neutropenia Guidelines.pdf' target=_blank>Neutropenia Guidelines</a>"
menuGuide[8]="<a href='doc/Osteoporosis and Vitamin D Guidelines.pdf' target=_blank>Osteoporosis and Vitamin D Guidelines</a>"
menuGuide[9]="<a href='doc/Post-Transplant Bronchoscopy Guidelines.pdf' target=_blank>Post-Transplant Bronchoscopy Guidelines</a>"
menuGuide[10]="<a href='doc/Vaccination Post-Transplant Guidelines.pdf' target=_blank>Vaccination Post-Transplant Guidelines</a>"
menuGuide[11]="<a href='doc/Vaccination Pre-Transplant Guidelines.pdf' target=_blank>Vaccination Pre-Transplant Guidelines</a>"

// Policies menu
var menuPolicy=new Array();
menuPolicy[0]="<a href='doc/Candidate Screening Policy.pdf' target=_blank>Candidate Screening Policy</a>"
menuPolicy[1]="<a href='doc/CDC Higher-than-Standard Risk Donor Info Form.pdf' target=_blank>CDC Higher-than-Standard Risk Donor Info Form</a>"
menuPolicy[2]="<a href='doc/Evaluation Update Policies.pdf' target=_blank>Evaluation Update Policies</a>"
menuPolicy[3]="<a href='doc/Hepatitis C and Cirrhosis Guidelines.pdf' target=_blank>Hepatitis C and Cirrhosis Guidelines</a>"
menuPolicy[4]="<a href='doc/Outpatient Chest Tube Placement.pdf' target=_blank>Outpatient Chest Tube Placement</a>"
menuPolicy[5]="<a href='doc/Pleural Drain Protocol.pdf' target=_blank>Pleural Drain Protocol</a>"
menuPolicy[6]="<a href='doc/Post-Transplant New Referral Policies.pdf' target=_blank>Post-Transplant New Referral Policies</a>"
menuPolicy[7]="<a href='doc/Pre-Transplant and Wait List Mgmt.pdf' target=_blank>Pre-Transplant and Wait List Mgmt</a>"
menuPolicy[8]="<a href='doc/Pre-Transplant Screening for Renal Insufficiency.pdf' target=_blank>Pre-Transplant Screening for Renal Insufficiency</a>"
menuPolicy[9]="<a href='doc/Selection Criteria - Heart Lung.pdf' target=_blank>Selection Criteria - Heart Lung</a>"
menuPolicy[10]="<a href='doc/Selection Criteria - Lung.pdf' target=_blank>Selection Criteria - Lung</a>"
menuPolicy[11]="<a href='doc/Tobacco Screening.pdf' target=_blank>Tobacco Screening</a>"
menuPolicy[12]="<a href='doc/Lung Transplant Candidates Caregiver Info Sheet.pdf' target=_blank>Transplant Candidates Caregiver Info Sheet</a>"
menuPolicy[13]="<a href='doc/Lung Transplant Caregiver Contract.pdf' target=_blank>Transplant Caregiver Contract</a>"
menuPolicy[14]="<a href='doc/Lung Transplant Patient Contract.pdf' target=_blank>Transplant Patient Contract</a>"
menuPolicy[15]="<a href='doc/Lung Cancer Screening Guidelines.pdf' target=_blank>Lung Cancer Screening Guidelines</a>"

// ID Review list menu
var menuIDReview=new Array();
menuIDReview[0]="<a target=_top href=default.aspx?tab=inf&page=vbs/lung/patient/IDReviewPreList.asp>Pre Transplant</a>"
menuIDReview[1]="<a target=_top href=default.aspx?tab=inf&page=vbs/lung/patient/IDReviewList.asp>Post Transplant</a>"

// Test Schedule menu
var menuTests=new Array();
menuTests[0]="<a target=_top href=default.aspx?tab=tests&page=lung/patTestSchedule.aspx&MRN=" + MRN + "&ID=" + ID + ">Patient</a>"
menuTests[1]="<a href=testSchedule.aspx target=mindscapeFrame>Patient List</a>"

// Tiedi List menu
var menuTiedi=new Array();
menuTiedi[0]="<a target=_top href=default.aspx?tab=tiedi&page=lung/tcrList.aspx>TCR</a>"
menuTiedi[1]="<a target=_top href=default.aspx?tab=tiedi&page=lung/trrList.aspx>TRR</a>"
menuTiedi[2]="<a target=_top href=default.aspx?tab=tiedi&page=lung/trfList.aspx>TRF</a>"
menuTiedi[3]="<a target=_blank href='doc/Tiedi example worksheet.pdf'>Example</a>"

// Tissue menu
var menuTissue=new Array();
menuTissue[0]="<a target=_top href=default.aspx?tab=tis&page=vbs/lung/research/BiospecimenList.asp>Biospecimen Repository</a>"

// Demographics menu
var menuDemog=new Array();
menuDemog[0]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/lung/patient/summary.asp&ID=" + ID + ">Summary</a>"
menuDemog[1]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/lung/patient/demographic.asp&ID=" + ID + ">Detail</a>"
menuDemog[2]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/lung/patient/emergency.asp&ID=" + ID + ">Emergency Contacts</a>"
menuDemog[3]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/lung/patient/otherContacts.asp&ID=" + ID + ">Other Contacts</a>"
menuDemog[4]="<a href=" + mscapej + "demographic/demographics.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Insurance menu
var menuInsur=new Array();
menuInsur[0]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/lung/patient/insurance1.asp&ID=" + ID + ">Primary</a>"
menuInsur[1]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/lung/patient/insurance2.asp&ID=" + ID + ">Secondary</a>"
menuInsur[2]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/lung/patient/insurance3.asp&ID=" + ID + ">Tertiary</a>"
menuInsur[3]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/lung/patient/insurance4.asp&ID=" + ID + ">Quaternary</a>"
menuInsur[4]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/lung/patient/insmaintain.asp&ID=" + ID + ">Maintenance</a>"
menuInsur[5]="<a href=" + mscapej + "coverage/patientCoverage.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Providers menu
var menuProv=new Array();
menuProv[0]="<a target=_top href=default.aspx?tab=prov&MRN=" + MRN + "&page=vbs/lung/patient/providers.asp&ID=" + ID + ">Tx</a>"
menuProv[1]="<a href=" + mscapej + "provider/provider.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Patient Appointments menu
var menuAppts=new Array();
menuAppts[0]="<a target=_top href=default.aspx?tab=appts&page=lung/apptPreTx.aspx&MRN=" + MRN + "&ID=" + ID + ">Pre-Tx Patient</a>"
menuAppts[1]="<a target=_top href=default.aspx?tab=appts&page=lung/apptPreTx.aspx>Pre-Tx Patient List</a>"
menuAppts[2]="<a target=_top href=default.aspx?tab=appts&page=lung/patAppts.aspx&MRN=" + MRN + "&ID=" + ID + ">Post-Tx Patient</a>"
menuAppts[3]="<a href=appts.aspx?process=1 target=mindscapeFrame>Post-Tx Patient List</a>"
menuAppts[4]="<a href="+mscapej+"appts/appts.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Labs menu
var menuLabs=new Array();
menuLabs[0]="<a target=_top href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + ID + "&app=lung>Tx Labs</a>"
menuLabs[1]="<a href=" + mscapej + "lab/lab.jsp&personMRN=" + MRN + "&hospCode=U&type=fullList&module=_lab&jsp=labList&tab=lab target=mindscapeFrame>Mscape Labs</a>"
menuLabs[2]="<a target=_blank href=" + max1Url + "/vbs/lung/reports/RemoteLabOrder.asp?ID=" + ID + ">Remote Lab Order</a>"

// Immunosup menu
var menuImmunp=new Array();
menuImmunp[0]="<a target=_top href=default.aspx?tab=immunp&page=immunosup.aspx&MRN=" + MRN + "&ID=" + ID + "&app=lung>MD Review</a>"
menuImmunp[1]="<a target=_top href=default.aspx?tab=immun&page=immunosupList.aspx_list=lung>Patient List</a>"

// Medications menu
var menuMeds=new Array();
menuMeds[0]="<a target=_top href=default.aspx?tab=med&MRN=" + MRN + "&page=vbs/lung/patient/medication.asp&ID=" + ID + ">Tx</a>"
menuMeds[1]="<a href=" + mscapec + "all_meds+" + MRN + " target=mindscapeFrame>Mscape</a>"

// Research menu
var menuRsch=new Array();
menuRsch[0]="<a target=_top href=default.aspx?tab=rsch&MRN=" + MRN + "&page=vbs/lung/patient/xvivoInd.asp&ID=" + ID + ">XVIVO Indicator</a>"
menuRsch[1]="<a target=_top href=default.aspx?tab=rsch&MRN=" + MRN + "&page=vbs/lung/reports/xvivoLetter.asp&ID=" + ID + ">XVIVO Letter</a>"
menuRsch[2]="<a target=_top href=default.aspx?tab=rsch&MRN=" + MRN + "&page=vbs/lung/research/BioSpecimenPat.asp&ID=" + ID + ">Biospecimen</a>"

// Social Work menu
var menuSw=new Array();
menuSw[0]="<a target=_top href=default.aspx?tab=sw&MRN=" + MRN + "&page=vbs/lung/patient/sipatList.asp&ID=" + ID + ">SIPAT</a>"
menuSw[1]="<a target=_top href=default.aspx?tab=sw&MRN=" + MRN + "&page=vbs/lung/patient/otpsiListPre.asp&ID=" + ID + ">Pre-Tx Psychiatry</a>"
menuSw[2]="<a target=_top href=default.aspx?tab=sw&MRN=" + MRN + "&page=vbs/lung/patient/otpsiListPost.asp&ID=" + ID + ">Post-Tx Psychiatry</a>"

// Pre-Tx menu
var menuPreTx=new Array();
menuPreTx[0]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/preTx.asp&ID=" + ID + ">Referrals</a>"
if(Referral.length>0){
  menuPreTx[1]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/medHx.asp&Referral=" + Referral + "&ID=" + ID + ">Med Hx/Clinical Info</a>"
  menuPreTx[2]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/txHistory.asp&Referral=" + Referral + "&ID=" + ID + ">Surgical/Tx History</a>"
  menuPreTx[3]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/riskFactors.asp&Referral=" + Referral + "&ID=" + ID + ">Risk Factors</a>"
  menuPreTx[4]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/PFTs.asp&Referral=" + Referral + "&ID=" + ID + ">PFTs/Functional Status</a>"
  menuPreTx[5]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/physActivityList.asp&Referral=" + Referral + "&ID=" + ID + ">FFP Questionnaire</a>"
  menuPreTx[6]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/studies.asp&Referral=" + Referral + "&ID=" + ID + ">Diagnostic Studies</a>"
  menuPreTx[7]="<a target=_top href=default.aspx?tab=pretx&page=labs.aspx&MRN=" + MRN + "&ID=" + ID + "&app=lung>Labs/Serology</a>"
  menuPreTx[8]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/organMatch.asp&Referral=" + Referral + "&ID=" + ID + ">Organ Matching</a>"
  menuPreTx[9]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/preTxOutcome.asp&Referral=" + Referral + "&ID=" + ID + ">Tx Committee</a>"
  menuPreTx[10]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/surgeonTalk.asp&Referral=" + Referral + "&ID=" + ID + ">Surgeon Evaluation</a>"
  menuPreTx[11]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/unosActiv.asp&Referral=" + Referral + "&ID=" + ID + ">UNOS Activation</a>"
}else{
  var preTxAlt="<a href=# onclick=\"alert('First select a Referral.');this.disabled=true\"><font color=grey>";
  menuPreTx[1]=preTxAlt + "Med Hx/Clinical Info</a>"
  menuPreTx[2]=preTxAlt + "Surgical/Tx History</a>"
  menuPreTx[3]=preTxAlt + "Risk Factors</a>"
  menuPreTx[4]=preTxAlt + "PFTs/Functional Status</a>"
  menuPreTx[5]=preTxAlt + "FFP Questionnaire</a>"
  menuPreTx[6]=preTxAlt + "Diagnostic Studies</a>"
  menuPreTx[7]=preTxAlt + "Labs/Serology</a>"
  menuPreTx[8]=preTxAlt + "Organ Matching</a>"
  menuPreTx[9]=preTxAlt + "Tx Committee</a>"
  menuPreTx[10]=preTxAlt + "Surgeon Evaluation</a>"
  menuPreTx[11]=preTxAlt + "UNOS Activation</a>"
}
// W/U Status menu
var menuWu=new Array();
menuWu[0]="<a target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/lung/wustatus/workup.asp&ID=" + ID + ">Referrals</a>"
if(Referral.length>0){
  menuWu[1]="<a target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/lung/wustatus/wuPerReferral.asp&Referral=" + Referral + "&ID=" + ID + ">Pre-Consult</a>"
  menuWu[2]="<a target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/lung/wustatus/wuPerReferral1.asp&Referral=" + Referral + "&ID=" + ID + ">Post-Consult</a>"
}else{
  var wuAlt="<a href=# onclick=\"alert('First select a Referral.');this.disabled=true\"><font color=grey>";
  menuWu[1]=wuAlt + "Pre-Consult</a>"
  menuWu[2]=wuAlt + "Post-Consult</a>"
}
// Immunizations menu
var menuImz=new Array();
menuImz[0]="<a target=_top href=default.aspx?tab=imz&MRN=" + MRN + "&page=vbs/lung/patient/Immuniz.asp&ID=" + ID + ">Tx</a>"
menuImz[1]="<a href=" + mscapej + "immun/immun.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Transplant menu
var menuTx=new Array();
menuTx[0]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/lung/transplant/transplant.asp&ID=" + ID + ">Transplant Dates</a>"
if(Tx.length>0){
  menuTx[1]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/lung/transplant/logistic.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Logistic Data</a>"
  menuTx[2]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/lung/transplant/donor.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Donor Data</a>"
  menuTx[3]="<a target=_top href=default.aspx?tab=tx&page=lung/pgdData.aspx&MRN=" + MRN + "&ID=" + ID + "&Referral=" + Referral + "&Tx=" + Tx + ">PGD Data</a>"
}else{
  var txAlt="<a href=# onclick=\"alert('First select a Transplant Date.');this.disabled=true\"><font color=grey>";
  menuTx[1]=txAlt + "Logistic Data</a>"
  menuTx[2]=txAlt + "Donor Data</a>"
  menuTx[3]=txAlt + "PGD Data</a>"
}
// Records Requests menu
var menuRecreq=new Array();
menuRecreq[0]="<a target=_top href=default.aspx?tab=recreq&page=lung/patRecReqs.aspx&MRN=" + MRN + "&ID=" + ID + ">Patient</a>"
menuRecreq[1]="<a href=recReqs.aspx target=mindscapeFrame>Patient List</a>"

// Transcripts menu
var menuNotes=new Array();
menuNotes[0]="<a target=_top href=default.aspx?tab=notes&page=notes.aspx&MRN=" + MRN + "&ID=" + ID + ">Tx Notes</a>"
menuNotes[1]="<a href=" + mscapej + "transcript/transcripts.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Reports menu
var menuRpt=new Array();
menuRpt[0]="<a target=_top href=default.aspx?tab=rpt&MRN=" + MRN + "&page=vbs/lung/reports/patSelect.asp&ID=" + ID + ">Patient</a>"
menuRpt[1]="<a target=_top href=default.aspx?tab=rpt&page=vbs/lung/reports/listSelect.asp target=_top>Patient List</a>"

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