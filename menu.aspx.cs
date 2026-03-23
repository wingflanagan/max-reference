using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

namespace TxEpic.max
{
    public partial class menu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DateTime dttm=DateTime.Now;
            String timeStamp = dttm.Year+dttm.Month.ToString("00")+dttm.Day.ToString("00")+dttm.Hour.ToString("00")+dttm.Minute.ToString("00")+dttm.Second.ToString("00");
            String tab=Request["tab"],page=Request["page"],mscapej="https://"+Session["msc"]+".mcis.washington.edu/mindscape/java/mscape.htm?page=",mscapec="https://"+Session["msc"]+".mcis.washington.edu/mindscape-uwmc/mindscape.cgi?_";
            String userId = (String)Session["user_id"], MRN = (String)Session["MRN"], ID = (String)Session["ID"], IPID = (String)Session["IPID"], RID = (String)Session["RID"], VID = (String)Session["VID"], HBVID = (String)Session["HBVID"], HCVID = (String)Session["HCVID"], HepID = (String)Session["HepID"], Referral = (String)Session["Referral"], Tx = (String)Session["Tx"], sTab = (String)Session["sTab"];
            String aHome = "", aFind = "", aInpat = "", aImmun = "", aImmunp = "", aScut = "", aImz = "", aRenal = "", aHtn = "", aHep = "", aHcv = "", aTreatHcv = "", aCkd = "", aLCkd = "", aLtfu = "", aTests = "", aFin = "", aOncall = "", aGuide = "", aTis = "", aDemog = "", aRef = "", aProv = "", aDr = "", aCe = "", aProt = "", aCult = "", aRoad = "", aRsrch = "", aSWfup = "", aBiop = "", aCom = "", aRemind = "", aRpt = "", aUrgt = "", aSCA = "", aPic = "", aTie = "", aMed = "", aRad = "", aTx = "", aLabs = "", aReqs = "", aInsur = "", aPreTx = "", aInf = "", aInfp = "", aWu = "", aHosp = "", aFup = "", aDFup = "", aProc = "", aVis = "", aTxc = "", aNotes = "", aAdmin = "";
            String dArrow=" <SPAN STYLE='font:8pt Arial'>&darr;",activate="<SPAN ID='aMenu' STYLE='font:9pt Arial;font-weight:bold;color:blue'>",deactivate="onClick='deactivate()'";
            mscapej="mscape.htm?page=";
            mscapec=mscapej;
            if (tab == "home") aHome = activate;
            else if (tab == "find") aFind = activate;
            else if (tab == "inpat") aInpat = activate;
            else if (tab == "immun") aImmun = activate;
            else if (tab == "immunp") aImmunp = activate;
            else if (tab == "imz") aImz = activate;
            else if (tab == "renal") aRenal = activate;
            else if (tab == "htn") aHtn = activate;
            else if (tab == "hep") aHep = activate;
            else if (tab == "hcv") aHcv = activate;
            else if (tab == "treathcv") aTreatHcv = activate;
            else if (tab == "ckd") aCkd = activate;
            else if (tab == "lckd") aLCkd = activate;
            else if (tab == "ltfu") aLtfu = activate;
            else if (tab == "tests") aTests = activate;
            else if (tab == "fin") aFin = activate;
            else if (tab == "oncall") aOncall = activate;
            else if (tab == "guide") aGuide = activate;
            else if (tab == "tis") aTis = activate;
            else if (tab == "demog") aDemog = activate;
            else if (tab == "ref") aRef = activate;
            else if (tab == "prov") aProv = activate;
            else if (tab == "dr") aDr = activate;
            else if (tab == "ce") aCe = activate;
            else if (tab == "prot") aProt = activate;
            else if (tab == "cult") aCult = activate;
            else if (tab == "rsrch") aRsrch = activate;
            else if (tab == "swfup") aSWfup = activate;
            else if (tab == "road") aRoad = activate;
            else if (tab == "biop") aBiop = activate;
            else if (tab == "com") aCom = activate;
            else if (tab == "remind") aRemind = activate;
            else if (tab == "rpt") aRpt = activate;
            else if (tab == "urgt") aUrgt = activate;
            else if (tab == "SCA") aSCA = activate;
            else if (tab == "pic") aPic = activate;
            else if (tab == "tie") aTie = activate;
            else if (tab == "med") aMed = activate;
            else if (tab == "rad") aRad = activate;
            else if (tab == "tx") aTx = activate;
            else if (tab == "labs") aLabs = activate;
            else if (tab == "reqs") aReqs = activate;
            else if (tab == "insur") aInsur = activate;
            else if (tab == "pretx") aPreTx = activate;
            else if (tab == "inf") aInf = activate;
            else if (tab == "infp") aInfp = activate;
            else if (tab == "wu") aWu = activate;
            else if (tab == "hosp") aHosp = activate;
            else if (tab == "fup") aFup = activate;
            else if (tab == "dfup") aDFup = activate;
            else if (tab == "proc") aProc = activate;
            else if (tab == "vis") aVis = activate;
            else if (tab == "txc") aTxc = activate;
            else if (tab == "scut") aScut = activate;
            else if (tab == "notes") aNotes = activate;
            else if (tab == "admin") aAdmin = activate;

            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n"+
            "<HTML><BODY "+deactivate+"><HEAD>\n"+
            "<script language=javascript>\n"+
            "var mscapej = '"+mscapej+"';\n"+
            "var mscapec = '"+mscapec+"';\n"+
            "var MRN = '"+MRN+"';\n"+
            "var ID = '"+ID+"';\n"+
            "var IPID = '"+IPID+"';\n"+
            "var RID = '" + RID + "';\n" +
            "var VID = '" + VID + "';\n" +
            "var Referral = '"+Referral+"';\n"+
            "var Tx = '"+Tx+"';\n"+
            "var Donor = '"+Session["Donor"]+"';\n"+
            "var Conf = '" + Session["Conf"] + "';\n" +
            "</script>\n"+
            "<script language=javascript src=menu.js?version="+timeStamp+"></script>\n"+
            "<TITLE>MAX Menu</TITLE>\n"+
            "</HEAD>\n"+
            "<table class=menu><tr>\n"+
            "<td class=menu><a class=menu href=default.aspx target=_top>"+aHome+"Home</a></td></tr>\n"+
            "<tr>"+
            "<td class=menu><a class=menu href=default.aspx?tab=find&page=findPat.aspx target=_top>" + aFind + "Find Patient</a></td></tr>\n");

            if ((bool)Session["DonorFullAccess"]) Response.Write("<tr><td class=menu><a class=menu href="+Session["max1Url"]+"/vbs/LKDCallLog.asp target=mindscapeFrame>LKD Call Log</a></td></tr>\n");
            
            if (MRN == null)
            {
                Session["ID"] = null;
                Session["IPID"] = null;
                Session["RID"] = null;
                Session["VID"] = null;
                Session["HBVID"] = null;
                Session["HCVID"] = null;
                Session["HepID"] = null;
                Session["Referral"] = null;
                Session["Tx"] = null;
            	Session["Donor"] = null;
                Session["Conf"] = null;
            	Session["sTab"] = null;

                Response.Write("<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuInPatient)\" onMouseout='delayhidemenu()'>" + aInpat + "Inpatients" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuImmunReview)\" onMouseout='delayhidemenu()'>" + aImmun + "Immunosup" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuIDReview)\" onMouseout='delayhidemenu()'>" + aInf + "ID Review" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuLt)\" onMouseout='delayhidemenu()'>" + aLtfu + "HBV Treatment" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTreatHCV)\" onMouseout='delayhidemenu()'>" + aTreatHcv + "HCV Treatment" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.aspx?tab=hep&page=vbs/ID/RecHepCDonor.asp target=_top>" + aHep + "HCV Surveillance</a></td></tr>\n" +
                "<tr>");
                //"<td class=menu><a class=menu href=default.aspx?tab=hep&page=vbs/hepatology/hepTreatmtList.asp target=_top>" + aHep + "Hepatology Care</a></td></tr>\n" +
                //"<tr>");
                //"<td class=menu><a class=menu href=default.aspx?tab=renal&page=vbs/Renal/renalDatabase.asp target=_top>" + aRenal + "Renal Patients</a></td></tr>\n" +
                //"<tr>"+
                //"<td class=menu><a class=menu href=default.aspx?tab=htn&page=vbs/HTN/htnDatabase.asp target=_top>" + aHtn + "HTN Patients</a></td></tr>\n"+
                //"<tr>");
                //if (userId == "mpeccoud" || userId == "kwicks" || userId == "baktha")
                //{
                //    Response.Write("<td class=menu><a class=menu href=default.aspx?tab=ckd&page=vbs/KidneyOffers.asp target=_top>" + aCkd + "Kidney Offers</a></td></tr>\n" +
                //      "<tr>");
                //}
                //"<td class=menu><a class=menu href=default.aspx?tab=ckd&page=vbs/CKD/ckdDatabase.asp target=_top>" + aCkd + "CKD Patients</a></td></tr>\n" +
                //"<tr>" +
                Response.Write("<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTests)\" onMouseout='delayhidemenu()'>" + aTests + "Tests"+dArrow+"</a></td></tr>\n" +
                "<tr>" +
                
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuRReqs)\" onMouseout='delayhidemenu()'>" + aLabs + "Lab/Task Due List" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.aspx?tab=lckd&page=callBackList.aspx target=_top>" + aLCkd + "Call-Back List</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.aspx?tab=ckd&page=STFUKidney.aspx target=_top>" + aCkd + "KP Short-term F/U</a></td></tr>\n" +
                //"<tr>" +
                //"<td class=menu><a class=menu href=default.aspx?tab=lckd&page=LTFUKidney.aspx target=_top>" + aLCkd + "KP Long-term Chklist</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.aspx?tab=reqs&page=recReqs.aspx target=_top>" + aReqs + "Record Requests</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuSCA)\" onMouseout='delayhidemenu()'>" + aSCA + "Agendas"+dArrow+"</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a href="+Session["max1Url"]+"/vbs/UrgentProcAgenda.asp target=mindscapeFrame STYLE='color:purple;font-weight:bold;text-decoration:none'>Urgent Proc Agenda</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.aspx?tab=rpt&page=vbs/reports/listSelect.asp target=_top>" + aRpt + "Reports</a></td></tr>\n" +
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTissue)\" onMouseout='delayhidemenu()'>" + aTis + "Research"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuOnCall)\" onMouseout='delayhidemenu()'>" + aOncall + "On Call"+dArrow+"</a></td></tr>\n"+
                //"<tr>"+
                //"<td class=menu><a class=menu href=default.aspx?tab=labs&page=onCallReporting.aspx target=_top>On Call Reporting</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuGuide)\" onMouseout='delayhidemenu()'>" + aGuide + "Guidelines"+dArrow+"</a></td></tr>\n");
                if ((bool)Session["Admin"]) Response.Write("<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuAdmin)\" onMouseout='delayhidemenu()'>"+aAdmin+"Admin"+dArrow+"</a></td></tr>\n");
            }
            else
            {
                Response.Write("<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuDemog)\" onMouseout='delayhidemenu()'>"+aDemog+"Demographics"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=scut&MRN=" + MRN + "&page=vbs/patient/shortcuts.asp&ID=" + ID + ">"+aScut+"Shortcuts</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuProv)\" onMouseout='delayhidemenu()'>"+aProv+"Providers"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=ref&MRN=" + MRN + "&page=vbs/patient/initialContact.asp&ID=" + ID + ">"+aRef+"Referrals</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuInsur)\" onMouseout='delayhidemenu()'>"+aInsur+"Insurance"+dArrow+"</a></td></tr>\n");
                if (Session["Donor"] != null)
                {
                    Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuWu)\" onMouseout='delayhidemenu()'>"+aWu+"W/U Status"+dArrow+"</a></td></tr>\n");
                }
                else
                {
                    Response.Write("<tr><td class=menu><a class=menu target=_top href=default.aspx?tab=wu&MRN=" + MRN + "&page=vbs/wustatus/workup.asp&ID="+ID+">"+aWu+"W/U Status</a></td></tr>\n");
                }
                Response.Write("<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTxCoord)\" onMouseout='delayhidemenu()'>"+aTxc+"Tx Regulatory"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuPreTx)\" onMouseout='delayhidemenu()'>"+aPreTx+"Pre-Tx"+dArrow+"</a></td></tr>\n");
                if (Session["Donor"] != null)
                {
                    Response.Write("<tr><td class=menu><a class=menu target=_top href=default.aspx?tab=infp&MRN=" + MRN + "&page=vbs/ID/InfectiousDisease.asp&ID=" + ID + ">" + aInfp + "Infectious Disease</a></td></tr>\n");
                }
                else
                {
                    Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuInfp)\" onMouseout='delayhidemenu()'>" + aInfp + "Infectious Disease" + dArrow + "</a></td></tr>\n");
                }
                Response.Write("<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuImz)\" onMouseout='delayhidemenu()'>"+aImz+"Immunizations"+dArrow+"</a></td></tr>\n"+
                "<tr>" +
                "<td class=menu><a class=menu href="+mscapej+"allergy/allergy.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Allergies</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=swfup&MRN=" + MRN + "&page=vbs/patient/SWFollowup.asp&ID=" + ID + ">" + aSWfup + "SW Follow-up</a></td></tr>\n");
                
                Response.Write("<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=dr&MRN=" + MRN + "&page=vbs/patient/donorRecipient.asp&ID="+ID+">"+aDr+"Donors/Recipients</a></td></tr>\n");
                if (Session["Donor"] != null)
                {
                    Response.Write("<tr><td class=menuDiv><a class=menu target=_top href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/transplant/transplant.asp&ID="+ID+"&IPID="+IPID+">"+aTx+"Procurement</a></td></tr>\n");
                    //Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuDTx)\" onMouseout='delayhidemenu()'>" + aTx + "Procurement" + dArrow + "</a></td></tr>\n");
                    Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuHosp)\" onMouseout='delayhidemenu()'>" + aHosp + "Hospitalization" + dArrow + "</a></td></tr>\n");
                    Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuDFup)\" onMouseout='delayhidemenu()'>" + aDFup + "Follow-up" + dArrow + "</a></td></tr>\n");
                
                }
                else
                {
                    Response.Write("<tr><td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTx)\" onMouseout='delayhidemenu()'>"+aTx+"Transplant"+dArrow+"</a></td></tr>\n");
                    Response.Write("<tr><td class=menu><a class=menu target=_top href=default.aspx?tab=hosp&MRN=" + MRN + "&page=vbs/inPatient/hospitalization.asp&ID=" + ID + ">"+aHosp+"Hospitalization</a></td></tr>\n");
                    Response.Write("<tr><td class=menu><a class=menu target=_top href=default.aspx?tab=vis&MRN=" + MRN + "&page=vbs/reports/postxcheckout.asp&ID=" + ID + ">" + aVis + "Post-Tx Checkout</a></td></tr>\n");
                    //Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuHosp)\" onMouseout='delayhidemenu()'>" + aHosp + "Hospitalization" + dArrow + "</a></td></tr>\n");
                    Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuFup)\" onMouseout='delayhidemenu()'>" + aFup + "Follow-up" + dArrow + "</a></td></tr>\n");
               
                }
                //Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuVis)\" onMouseout='delayhidemenu()'>"+aVis+"Visits"+dArrow+"</a></td></tr>\n");              
                
                //Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuHtn)\" onMouseout='delayhidemenu()'>"+aHtn+"HTN"+dArrow+"</a></td></tr>\n");
                
                //else if (sTab == "ckd")
                //{
                //    Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuCkd)\" onMouseout='delayhidemenu()'>"+aCkd+"CKD"+dArrow+"</a></td></tr>\n");
                //}
                //else if (sTab == "renal")
                //{
                //    Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuRenal)\" onMouseout='delayhidemenu()'>"+aRenal+"Renal"+dArrow+"</a></td></tr>\n");
                //}
                Response.Write("<tr><td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuLtfu)\" onMouseout='delayhidemenu()'>"+aLtfu+"HBV Treatment"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/patient/medicalEvent.asp&ID="+ID+">"+aCe+"Clinical Events</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=prot&MRN=" + MRN + "&page=vbs/patient/protocols.asp&ID="+ID+">"+aProt+"Protocol</a></td></tr>\n" +
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=cult&MRN=" + MRN + "&page=vbs/patient/culture.asp&ID="+ID+">"+aCult+"Culture</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuLabs)\" onMouseout='delayhidemenu()'>"+aLabs+"Labs"+dArrow+"</a></td></tr>\n"+               
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuImmunp)\" onMouseout='delayhidemenu()'>"+aImmunp+"Immunosup"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=road&MRN=" + MRN + "&page=vbs/immunoRoadmap/roadmap.asp&ID=" + ID + ">" + aRoad + "Roadmap</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuMeds)\" onMouseout='delayhidemenu()'>" + aMed + "Medications" + dArrow + "</a></td></tr>\n" +               
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuHCV)\" onMouseout='delayhidemenu()'>" + aHcv + "HCV Treatment" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=hep&MRN=" + MRN + "&page=vbs/hepatology/LiverTumorPresentations.asp&ID=" + ID + ">" + aHep + "Liver Tumor Board</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuProc)\" onMouseout='delayhidemenu()'>" + aProc + "Procedures" + dArrow + "</a></td></tr>\n" +
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"finding/findings.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Findings</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"appts/appts.jsp&personMRN=" + MRN + "&hospCode=U target=mindscapeFrame>Appointments</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuResearch)\" onMouseout='delayhidemenu()'>" + aRsrch + "Research" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=tests&MRN=" + MRN + "&page=vbs/patient/testSchedule.asp&ID=" + ID + ">"+aTests+"Tests Schedule</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuReqs)\" onMouseout='delayhidemenu()'>" + aReqs + "Record Requests" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuRad)\" onMouseout='delayhidemenu()'>" + aRad + "Radiology" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href="+mscapej+"vascular/vascular.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Vascular</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuPath)\" onMouseout='delayhidemenu()'>" + aBiop + "Pathology" + dArrow + "</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href="+mscapej+"cardiology/cardiology.jsp&personMRN="+MRN+"&hospCode=U#ekg_tab target=mindscapeFrame>Cardiology</a></td></tr>\n"+
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuNotes)\" onMouseout='delayhidemenu()'>"+aNotes+"Transcripts"+dArrow+"</a></td></tr>\n"+               
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=com&MRN=" + MRN + "&page=vbs/patient/communicationLog.asp&ID="+ID+">"+aCom+"Communications</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=remind&MRN=" + MRN + "&page=vbs/patient/reminderLog.asp&ID="+ID+">"+aRemind+"Reminders</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuRpt)\" onMouseout='delayhidemenu()'>"+aRpt+"Reports"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=tie&MRN=" + MRN + "&page=vbs/patient/unosTiedi.asp&app=&ID=" + ID + ">" + aTie + "UNOS Tiedi</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=pic&MRN=" + MRN + "&page=vbs/patient/picture.asp&app=&ID=" + ID + ">" + aPic + "Picture</a></td></tr>\n");
            }
            Response.Write("<tr><td height=100%></td></tr>\n</table></BODY></HTML>");
        }
    }
}