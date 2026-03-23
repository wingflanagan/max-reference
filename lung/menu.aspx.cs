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

namespace TxEpic.max.lung
{
    public partial class menu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DateTime dttm=DateTime.Now;
            String timeStamp = dttm.Year+dttm.Month.ToString("00")+dttm.Day.ToString("00")+dttm.Hour.ToString("00")+dttm.Minute.ToString("00")+dttm.Second.ToString("00");
            String tab=Request["tab"],page=Request["page"],mscapej="https://"+Session["msc"]+".mcis.washington.edu/mindscape/java/mscape.htm?page=",mscapec="https://"+Session["msc"]+".mcis.washington.edu/mindscape-uwmc/mindscape.cgi?_";
            String MRN=(String)Session["MRN"],ID=(String)Session["ID"],IPID=(String)Session["IPID"],VID=(String)Session["VID"],HBVID=(String)Session["HBVID"],Referral=(String)Session["Referral"],Tx=(String)Session["Tx"],sTab=(String)Session["sTab"];
            String aHome="",aFind="",aImmun="",aImmunp="",aScut="",aImz="",aFin="",aFa="",aOncall="",aSw="",aTxr="",aDemog="",aRef="",aProv="",aDr="",aCom="",aRemind="",aRpt="",aTis="",aPic="",aMed="",aTx="",aCe="",aTieForms="",aTiedi="",aLabs="",aPFTs="",aInsur="",aPreTx="",aInf="",aInfp="",aRsch="",aWu="",aProc="",aAppts="",aTests="",aDocs="",aNotes="",aRecreq="";
            String dArrow=" <SPAN STYLE='font:8pt Arial'>&darr;",activate="<SPAN ID='aMenu' STYLE='font:9pt Arial;font-weight:bold;color:blue'>",deactivate="onClick='deactivate()'";
            mscapej="../mscape.htm?page=";
            mscapec=mscapej;
            if (tab == "home") aHome = activate;
            else if (tab == "find") aFind = activate;
            else if (tab == "immun") aImmun = activate;
            else if (tab == "immunp") aImmunp = activate;
            else if (tab == "imz") aImz = activate;
            else if (tab == "fin") aFin = activate;
            else if (tab == "fa") aFa = activate;
            else if (tab == "oncall") aOncall = activate;
            else if (tab == "demog") aDemog = activate;
            else if (tab == "ref") aRef = activate;
            else if (tab == "prov") aProv = activate;
            else if (tab == "dr") aDr = activate;
            else if (tab == "com") aCom = activate;
            else if (tab == "remind") aRemind = activate;
            else if (tab == "rpt") aRpt = activate;
            else if (tab == "tis") aTis = activate;
            else if (tab == "pic") aPic = activate;
            else if (tab == "med") aMed = activate;
            else if (tab == "sw") aSw = activate;
            else if (tab == "pretx") aPreTx = activate;
            else if (tab == "inf") aInf = activate;
            else if (tab == "infp") aInfp = activate;
            else if (tab == "rsch") aRsch = activate;
            else if (tab == "tx") aTx = activate;
            else if (tab == "ce") aCe = activate;
            else if (tab == "tiedi") aTiedi = activate;
            else if (tab == "tieforms") aTieForms = activate;
            else if (tab == "labs") aLabs = activate;
            else if (tab == "pfts") aPFTs = activate;
            else if (tab == "insur") aInsur = activate;
            else if (tab == "wu") aWu = activate;
            else if (tab == "txr") aTxr = activate;
            else if (tab == "proc") aProc = activate;
            else if (tab == "appts") aAppts = activate;
            else if (tab == "tests") aTests = activate;
            else if (tab == "docs") aDocs = activate;
            else if (tab == "scut") aScut = activate;
            else if (tab == "notes") aNotes = activate;
            else if (tab == "recreq") aRecreq = activate;
            
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n"+
            "<HTML><BODY "+deactivate+"><HEAD>\n"+
            "<script language=javascript>\n"+
            "var max1Url = '"+Session["max1Url"]+"';\n"+
            "var mscapej = '"+mscapej+"';\n"+
            "var mscapec = '"+mscapec+"';\n"+
            "var MRN = '"+MRN+"';\n"+
            "var ID = '"+ID+"';\n"+
            "var IPID = '"+IPID+"';\n"+
            "var VID = '"+VID+"';\n"+
            "var Referral = '"+Referral+"';\n"+
            "var Tx = '"+Tx+"';\n"+
            "</script>\n"+
            "<script language=javascript src=menu.js?version="+timeStamp+"></script>\n"+
            "<TITLE>MAX Lung Menu</TITLE>\n"+
            "</HEAD>\n"+
            "<table class=menu><tr>\n"+
            "<td class=menu><a class=menu href=default.aspx target=_top>"+aHome+"Home</a></td></tr>\n"+
            "<tr>"+
            "<td class=menu><a class=menu href=default.aspx?tab=find&page=lung/findPat.aspx target=_top>" + aFind + "Find Patient</a></td></tr>\n"+
            "<tr>"+
            "<td class=menu><a class=menu href=reminders.aspx target=mindscapeFrame>" + aRemind + "RN Reminders</a></td></tr>\n");
            
            if (MRN == null)
            {
                Session["ID"] = null;
                Session["IPID"] = null;
                Session["VID"] = null;
                Session["HBVID"] = null;
                Session["Referral"] = null;
                Session["Tx"] = null;
            	Session["Donor"] = null;
            	Session["sTab"] = null;

                Response.Write("<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuAppt)\" onMouseout='delayhidemenu()'>" + aAppts + "Appointments"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.aspx?tab=com&page=vbs/lung/committeeList.asp target=_top>" + aCom + "Tx Committees</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.aspx?tab=tests&page=lung/testSchedule.aspx target=_top>" + aTests + "Test Schedule</a></td></tr>\n" +
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTiedi)\" onMouseout='delayhidemenu()'>" + aTiedi + "Tiedi List"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.aspx?tab=immun&page=immunosupList.aspx_list=lung target=_top>" + aImmun + "Immunosup</a></td></tr>\n" +
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuIDReview)\" onMouseout='delayhidemenu()'>" + aInf + "ID Review"+dArrow+"</a></td></tr>\n" +
                "<tr>" +
                "<td class=menu><a class=menu href=default.aspx?tab=fin&page=vbs/lung/finance.asp target=_top>" + aFin + "Finance</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.aspx?tab=fa&page=vbs/lung/reports/fellowAccess.asp target=_top>" + aFa + "Fellow Access</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.aspx?tab=recreq&page=lung/recReqs.aspx target=_top>" + aRecreq + "Records Requests</a></td></tr>\n" +
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuGuide)\" onMouseout='delayhidemenu()'>Guidelines"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuPolicy)\" onMouseout='delayhidemenu()'>Policies"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.aspx?tab=rpt&page=vbs/lung/reports/listSelect.asp target=_top>" + aRpt + "Reports</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTissue)\" onMouseout='delayhidemenu()'>" + aTis + "Research"+dArrow+"</a></td></tr>\n");
            }
            else
            {
                Response.Write("<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuDemog)\" onMouseout='delayhidemenu()'>"+aDemog+"Demographics"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=scut&MRN=" + MRN + "&page=vbs/patient/shortcuts.asp&ID=" + ID + ">"+aScut+"Shortcuts</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTests)\" onMouseout='delayhidemenu()'>"+aTests+"Test Schedule"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuProv)\" onMouseout='delayhidemenu()'>"+aProv+"Providers"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=ref&MRN=" + MRN + "&page=vbs/lung/patient/initialContact.asp&ID=" + ID + ">"+aRef+"Referrals</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuInsur)\" onMouseout='delayhidemenu()'>"+aInsur+"Insurance"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuWu)\" onMouseout='delayhidemenu()'>"+aWu+"W/U Status"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=txr&MRN=" + MRN + "&page=vbs/lung/nursing/nursing.asp&ID=" + ID + ">"+aTxr+"Tx Regulatory Edu</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuRsch)\" onMouseout='delayhidemenu()'>"+aRsch+"Research"+dArrow+"</a></td></tr>\n"+
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuSw)\" onMouseout='delayhidemenu()'>"+aSw+"Social Work"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuPreTx)\" onMouseout='delayhidemenu()'>"+aPreTx+"Pre-Tx"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=infp&MRN=" + MRN + "&page=vbs/lung/ID/InfectiousDisease.asp&ID="+ID+">"+aInfp+"Infectious Disease</a></td></tr>\n"+
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuImz)\" onMouseout='delayhidemenu()'>"+aImz+"Immunizations"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"allergy/allergy.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Allergies</a></td></tr>\n" +
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuTx)\" onMouseout='delayhidemenu()'>"+aTx+"Transplant"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuAppts)\" onMouseout='delayhidemenu()'>"+aAppts+"Appointments"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"visits/visits.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Visits</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.aspx?tab=ce&page=lung/clinicalEvents.aspx&MRN=" + MRN + "&ID=" + ID + " target=_top>"+aCe+"Clinical Events</a></td></tr>\n" +
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuLabs)\" onMouseout='delayhidemenu()'>"+aLabs+"Labs"+dArrow+"</a></td></tr>\n"+               
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=pfts&MRN=" + MRN + "&page=vbs/lung/patient/PFTs.asp&ID="+ID+">"+aPFTs+"PFTs</a></td></tr>\n"+
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuImmunp)\" onMouseout='delayhidemenu()'>"+aImmunp+"Immunosup"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuMeds)\" onMouseout='delayhidemenu()'>"+aMed+"Medications"+dArrow+"</a></td></tr>\n"+               
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"procedure/procedure.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Procedures</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"finding/findings.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Findings</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"radiology/radiology.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Radiology</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"vascular/vascular.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Vascular</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"pathology/pathology.jsp&personMRN="+MRN+"&hospCode=U target=mindscapeFrame>Pathology</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href="+mscapej+"cardiology/cardiology.jsp&personMRN="+MRN+"&hospCode=U#ekg_tab target=mindscapeFrame>Cardiology</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuRecreq)\" onMouseout='delayhidemenu()'>Records Request"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menuDiv><a class=menu href=default.aspx?tab=docs&page=lung/docs.aspx&MRN=" + MRN + "&ID=" + ID + " target=_top>"+aDocs+"Documents</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuNotes)\" onMouseout='delayhidemenu()'>"+aNotes+"Transcripts"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=com&page=comList.aspx&MRN=" + MRN + "&ID=" + ID + "&app=lung>"+aCom+"Communications</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=tiedi&MRN=" + MRN + "&page=vbs/lung/patient/TiediQuestionnaireList.asp&ID="+ID+">"+aTiedi+"Tiedi QNR</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=tieforms&MRN=" + MRN + "&page=vbs/lung/patient/unosTiedi.asp&ID="+ID+">"+aTieForms+"Tiedi Forms</a></td></tr>\n"+
                "<tr>" +
                "<td class=menu><a class=menu href=default.htm onClick=\"return dropdownmenu(this,event,menuRpt)\" onMouseout='delayhidemenu()'>"+aRpt+"Reports"+dArrow+"</a></td></tr>\n"+
                "<tr>"+
                "<td class=menu><a class=menu target=_top href=default.aspx?tab=pic&MRN="+MRN+"&page=vbs/patient/picture.asp&app=lung&ID="+ID+">"+aPic+"Picture</a></td></tr>\n");
            }
            Response.Write("<tr><td height=100%></td></tr>\n</table></BODY></HTML>");
        }
    }
}