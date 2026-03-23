// Demographics menu
var menuDemog=new Array();
menuDemog[0]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/heart/patient/demographic.asp&ID=" + ID + ">Summary</a>"
menuDemog[1]="<a target=_top href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/heart/patient/emergency.asp&ID=" + ID + ">Emergency Contacts</a>"
menuDemog[2]="<a href=" + mscapej + "demographic/demographics.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// ID Review list menu
var menuIDReview=new Array();
menuIDReview[0]="<a target=_top href=default.aspx?tab=inf&page=vbs/heart/patient/IDReviewPreList.asp>Pre-Tx</a>"
menuIDReview[1]="<a target=_top href=default.aspx?tab=inf&page=vbs/heart/reports/InpatHCVConsent.asp>Pre-Tx Inpatient HCV Consent</a>"
menuIDReview[2]="<a target=_top href=default.aspx?tab=inf&page=vbs/heart/patient/IDReviewList.asp>Post-Tx</a>"
menuIDReview[3]="<a target=_top href=default.aspx?tab=inf&page=vbs/heart/ID/RecHRiskDonor.asp>Increased Risk List</a>"

// Insurance menu
var menuInsur=new Array();
menuInsur[0]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/heart/patient/insurance1.asp&ID=" + ID + ">Primary</a>"
menuInsur[1]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/heart/patient/insurance2.asp&ID=" + ID + ">Secondary</a>"
menuInsur[2]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/heart/patient/insurance3.asp&ID=" + ID + ">Tertiary</a>"
menuInsur[3]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/heart/patient/insurance4.asp&ID=" + ID + ">Quaternary</a>"
menuInsur[4]="<a target=_top href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/heart/patient/insmaintain.asp&ID=" + ID + ">Maintenance</a>"
menuInsur[5]="<a href=" + mscapej + "coverage/patientCoverage.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Policies menu
var menuPolicy=new Array();
menuPolicy[0]="<a href='/doc/Acute_Rejection_Flow_Sheet.pdf' target=_blank>Acute Rejection Flow Sheet</a>"
menuPolicy[1]="<a href='/doc/Advance Heart Failure Pathway.pdf' target=_blank>Advance Heart Failure Pathway</a>"
menuPolicy[2]="<a href='/doc/Heart Transplant Care Pathway.pdf' target=_blank>Heart Transplant Care Pathway</a>"
menuPolicy[3]="<a href='/doc/Arrhythmia Medication Card.pdf' target=_blank>Arrhythmia Medication Card</a>"
menuPolicy[4]="<a href='/doc/DSA Monitoring.pdf' target=_blank>DSA Monitoring</a>"
menuPolicy[5]="<a href='/doc/Endomyocardial Biopsy.pdf' target=_blank>Endomyocardial Biopsy</a>"
menuPolicy[6]="<a href='/doc/Heart Failure Diuretic Protocol.pdf' target=_blank>Heart Failure Diuretic Protocol</a>"
menuPolicy[7]="<a href='/doc/Heart CDC Higher Risk Donor.pdf' target=_blank>Higher Risk Donor</a>"
menuPolicy[8]="<a href='/doc/Transplant AMR Protocol.pdf' target=_blank>Transplant AMR Protocol</a>"
menuPolicy[9]="<a href='/doc/Transplant Medication Handbook.pdf' target=_blank>Transplant Medication Handbook</a>"
menuPolicy[10]="<a href='/doc/Post Cardiac Transplant 1 year Matrix.pdf' target=_blank>Post Cardiac Transplant 1 year Matrix</a>"
menuPolicy[11]="<a href='/doc/Vaccination Pre-Transplant Guidelines.pdf' target=_blank>Vaccination Pre-Tx Guidelines</a>"
menuPolicy[12]="<a href='/doc/Vaccination Post-Transplant Guidelines.pdf' target=_blank>Vaccination Post-Tx Guidelines</a>"
menuPolicy[13]="<a href='/doc/Influenza Vaccines.pdf' target=_blank>Influenza Vaccines</a>"
menuPolicy[14]="<a href='/doc/Final SOT Flu Memo.pdf' target=_blank>Final SOT Flu Memo</a>"
menuPolicy[15]="<a href='/doc/Heart Allocation Travel Time.pdf' target=_blank>Heart Allocation Travel Time</a>"

// Providers menu
var menuProv=new Array();
menuProv[0]="<a target=_top href=default.aspx?tab=prov&MRN=" + MRN + "&page=vbs/heart/patient/providers.asp&ID=" + ID + ">Tx</a>"
menuProv[1]="<a href=" + mscapej + "provider/provider.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Patient Appointments menu
var menuAppts=new Array();
menuAppts[0]="<a target=_top href=default.aspx?tab=appts&page=heart/apptPreTx.aspx&MRN=" + MRN + "&ID=" + ID + ">Pre-Tx</a>"
menuAppts[1]="<a href=" + mscapej + "appts/appts.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Labs menu
var menuLabs=new Array();
menuLabs[0]="<a target=_top href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + ID + "&app=heart>Tx</a>"
menuLabs[1]="<a href=" + mscapej + "lab/lab.jsp&personMRN=" + MRN + "&hospCode=U&type=fullList&module=_lab&jsp=labList&tab=lab target=mindscapeFrame>Mscape</a>"

// Immunosup menu
var menuImmunp=new Array();
menuImmunp[0]="<a target=_top href=default.aspx?tab=immunp&page=immunosup.aspx&MRN=" + MRN + "&ID=" + ID + "&app=heart>MD Review</a>"
menuImmunp[1]="<a target=_top href=default.aspx?tab=immun&page=immunosupList.aspx_list=heart>Patient List</a>"
menuImmunp[2]="<a target=_top href=default.aspx?tab=immunp&MRN=" + MRN + "&page=vbs/heart/reports/letterLabRemind.asp&ID=" + ID + ">Lab Reminder Letter</a>"

// Medications menu
var menuMeds=new Array();
menuMeds[0]="<a target=_top href=default.aspx?tab=med&MRN=" + MRN + "&page=vbs/heart/patient/medication.asp&ID=" + ID + ">Tx</a>"
menuMeds[1]="<a href=" + mscapec + "all_meds+" + MRN + " target=mindscapeFrame>Mscape</a>"

// Pre-Tx menu
var menuPreTx=new Array();
menuPreTx[0]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/preTx.asp&ID=" + ID + ">Referrals</a>"
if(Referral.length>0){
  menuPreTx[1]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/medHx.asp&Referral=" + Referral + "&ID=" + ID + ">Med Hx/Clinical Info</a>"
  menuPreTx[2]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/txHistory.asp&Referral=" + Referral + "&ID=" + ID + ">Surgical/Tx History</a>"
  menuPreTx[3]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/PFTs.asp&Referral=" + Referral + "&ID=" + ID + ">PFTs/Functional Status</a>"
  menuPreTx[4]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/studies.asp&Referral=" + Referral + "&ID=" + ID + ">Cath/Dx Studies</a>"
  menuPreTx[5]="<a target=_top href=default.aspx?tab=pretx&page=studies.aspx&MRN=" + MRN + "&ID=" + ID + "&Referral=" + Referral + "&Tx=&app=heart>Other Studies</a>"
  menuPreTx[6]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/organMatch.asp&Referral=" + Referral + "&ID=" + ID + ">Organ Matching</a>"
  menuPreTx[7]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/preTxOutcome.asp&Referral=" + Referral + "&ID=" + ID + ">Tx Committee</a>"
  menuPreTx[8]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/surgeonEval.asp&Referral=" + Referral + "&ID=" + ID + ">Surgeon Evaluation</a>"
  menuPreTx[9]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/surgeonTalk.asp&Referral=" + Referral + "&ID=" + ID + ">Surgeon Talk</a>"
  menuPreTx[10]="<a target=_top href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/heart/pre-tx/unosActiv.asp&Referral=" + Referral + "&ID=" + ID + ">UNOS Activation</a>"
}else{
  var preTxAlt="<a href=# onclick=\"alert('First select a Referral.');this.disabled=true\"><font color=grey>";
  menuPreTx[1]=preTxAlt + "Med Hx/Clinical Info</a>"
  menuPreTx[2]=preTxAlt + "Surgical/Tx History</a>"
  menuPreTx[3]=preTxAlt + "PFTs/Functional Status</a>"
  menuPreTx[4]=preTxAlt + "Heart Cath Studies</a>"
  menuPreTx[5]=preTxAlt + "Other Studies</a>"
  menuPreTx[6]=preTxAlt + "Organ Matching</a>"
  menuPreTx[7]=preTxAlt + "Tx Committee</a>"
  menuPreTx[8]=preTxAlt + "Surgeon Evaluation</a>"
  menuPreTx[9]=preTxAlt + "Surgeon Talk</a>"
  menuPreTx[10]=preTxAlt + "UNOS Activation</a>"
}
// Immunizations menu
var menuImz=new Array();
menuImz[0]="<a target=_top href=default.aspx?tab=imz&MRN=" + MRN + "&page=vbs/heart/patient/Immuniz.asp&ID=" + ID + ">Tx</a>"
menuImz[1]="<a href=" + mscapej + "immun/immun.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Transplant menu
var menuTx=new Array();
menuTx[0]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/heart/transplant/transplant.asp&ID=" + ID + ">Transplant Dates</a>"
if(Tx.length>0){
  menuTx[1]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/heart/transplant/logistic.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Logistic Data</a>"
  menuTx[2]="<a target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/heart/transplant/donor.asp&Referral=" + Referral + "&ID=" + ID + "&Tx=" + Tx + ">Donor Data</a>"
  menuTx[3]="<a target=_top href=default.aspx?tab=tx&page=studies.aspx&MRN=" + MRN + "&ID=" + ID + "&Referral=" + Referral + "&Tx=" + Tx + "&app=heart>Studies</a>"
}else{
  var txAlt="<a href=# onclick=\"alert('First select a Transplant Date.');this.disabled=true\"><font color=grey>";
  menuTx[1]=txAlt + "Logistic Data</a>"
  menuTx[2]=txAlt + "Donor Data</a>"
  menuTx[3]=txAlt + "Studies</a>"
}
// Procedures menu
var menuProc=new Array();
menuProc[0]="<a target=_top href=default.aspx?tab=proc&MRN=" + MRN + "&page=vbs/procedure/listofProc.asp&ID=" + ID + ">Tx</a>"
menuProc[1]="<a href=" + mscapej + "procedure/procedure.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

// Transcripts menu
var menuNotes=new Array();
menuNotes[0]="<a target=_top href=default.aspx?tab=notes&page=notes.aspx&MRN=" + MRN + "&ID=" + ID + ">Tx Notes</a>"
menuNotes[1]="<a href=" + mscapej + "transcript/transcripts.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Mscape</a>"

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