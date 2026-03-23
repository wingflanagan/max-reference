using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

namespace TxEpic.max.rpt
{
    public partial class heartMCS : System.Web.UI.Page
    {
        protected String MRN,patientId;
        protected SqlConnection conn_max1;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('heartMCS.aspx?sortBy="+Request["sortBy"]+"');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2 color=purple><b>Please wait...</b></font><br><br>\n" +
            	"<img src=/wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            else if (Request["ex"] == "1") Response.ContentType = "application/vnd.ms-excel";
            String conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString();
            String userJob,attendings,attendSurgs,vadSpeed,tahBpm,dop,inrGoal,pt,ptDt,ptVl,inr,inrDt,inrVl,ptinr,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            int cnt=0;
            SqlConnection conn_max;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;            
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            function.LogAccess(userId,"heart",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            userJob = function.GetEmployeeInfo("Job",userId,"heart",conn_maxStr);
            
            Response.Write("<html><head>"+
            "<title>MAX Active MCS Patient List</title>"+
            "<style type='text/css'>"+
            "table { page-break-inside:auto }"+
            "thead { display:table-header-group }"+
            "tr    { page-break-inside:avoid; page-break-after:auto }"+
            "</style></head>\n"+
            "<body bgcolor=white style='font:10pt Arial'><center>\n"+
            "<font size=3><b>Active MCS Patient List as of "+DateTime.Now+"</b></font>");
            if (Request["ex"] != "1") Response.Write("<br><a href='heartMCS.aspx?sortBy="+Request["sortBy"]+"&ex=1'><font size=1 color=blue>Export to Excel</font></a>");
            Response.Write("\n<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>\n<thead>"+
            "<tr bgcolor=lightyellow><td></td><td align=center><b><a href='heartMCS.aspx?process=1&sortBy=PatName'>Name</a></td><td align=center><b>MRN</td>"+
            "<td align=center><b><a href='heartMCS.aspx?process=1&sortBy=w.ReferralDate,PatName'>Referred</a></td><td align=center><b>Status</td><td align=center><b>Device</td><td><b>Lavare Cycle</td><td align=center><b>VAD Speed / TAH BPM</td>"+
            "<td align=center><b>Implanted</td><td align=center><b>Attending</td><td align=center><b>Attending Surgeon</td><td align=center><b>Doppler Opening Pressure</td><td align=center><b>PT / INR</td><td align=center><b>INR Goal Range</td></tr></thead>\n");
            sql = new SqlCommand("SELECT PatName=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HeartPatientStatus,w.ReferralID,w.ReferralDate"+
            ",p.InotropicSupport,p.MechSptDevice,p.ImplantDate,p.LavareCycle"+
            " FROM PatientDemographic d,"+
            " WorkupHeart w,"+
            " PreTxHeartClinical p"+
            " WHERE d.HeartPatient = 1"+
            " AND d.HeartPatientStatus not like '%Denied%'"+
            " AND d.HeartPatientStatus not like '%Died%'"+
            " AND d.HeartPatientStatus not in ('Deferred','Not a Candidate','Transferred to Another Center','Withdrew')"+
            " AND d.PatientID = w.PatientID"+
            " AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID)"+
            " AND w.ReferralID = p.ReferralID"+
            " AND isnull(p.ImplantDate,'1/1/1900') != '1/1/1900'"+
            " AND NOT EXISTS (SELECT * From HeartTransplants t WHERE p.ReferralID = t.ReferralID)"+
            " ORDER BY "+Request["sortBy"],conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                ++cnt;
                MRN = (String)rs["MRN"];
                patientId = rs["PatientID"].ToString();
                attendings = "";
                sql1 = new SqlCommand("SELECT ph.LName+', '+ph.FName" +
                " FROM Providers pr,Physicians ph" +
                " WHERE pr.PatientID = " + patientId +
                " AND pr.Attending = 1" +
                " AND pr.Inactive = 0" +
                " AND pr.PhysicianID = ph.PhysicianID" +
                " ORDER BY ph.LName,ph.FName", conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    if (attendings.Length > 0) attendings = attendings + "<br>";
                    attendings = attendings + rs1[0];
                }
                rs1.Close();                
                attendSurgs = "";
                sql1 = new SqlCommand("SELECT ph.LName+', '+ph.FName" +
                " FROM Providers pr,Physicians ph" +
                " WHERE pr.PatientID = " + patientId +
                " AND pr.AttendingSurg = 1" +
                " AND pr.Inactive = 0" +
                " AND pr.PhysicianID = ph.PhysicianID" +
                " ORDER BY ph.LName,ph.FName", conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    if (attendSurgs.Length > 0) attendSurgs = attendSurgs + "<br>";
                    attendSurgs = attendSurgs + rs1[0];
                }
                rs1.Close();                
                sql1 = new SqlCommand("SELECT * FROM heartCE" +
                " WHERE PatientID = " + patientId +
                " AND Event = 'VAD Speed'", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) vadSpeed = "VAD Speed " + function.trimTime(rs1["EventDt"].ToString())+": "+(String)rs1["EventVal"];
                else vadSpeed = "";
                rs1.Close();
                tahBpm = "";
                sql1 = new SqlCommand("SELECT * FROM heartCE" +
                " WHERE PatientID = " + patientId +
                " AND Event = 'TAH BPM'", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    if (vadSpeed.Length > 0) tahBpm = "<br>";
                    tahBpm = tahBpm + "TAH BPM " + function.trimTime(rs1["EventDt"].ToString())+": "+(String)rs1["EventVal"];
                }
                rs1.Close();
                sql1 = new SqlCommand("SELECT * FROM heartCE" +
                " WHERE PatientID = " + patientId +
                " AND Event = 'DOP'", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) dop = function.trimTime(rs1["EventDt"].ToString())+": "+(String)rs1["EventVal"];
                else dop = "";
                rs1.Close();
                sql1 = new SqlCommand("SELECT * FROM heartCE" +
                " WHERE PatientID = " + patientId +
                " AND Event = 'INR Goal'", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) inrGoal = function.trimTime(rs1["EventDt"].ToString())+": "+(String)rs1["EventVal"];
                else inrGoal = "";
                rs1.Close();
                ptDt = "";
                ptVl = "";
                inrDt = "";
                inrVl = "";
                ptinr = "";
                pt = getLab("PROPAT","PROTHROMBIN TIME PATIENT",19);
                inr = getLab("PROINR","PROTHROMBIN INR",20);
                if (pt.Length > 0)
                {
                    ptDt = pt.Substring(0,pt.IndexOf("|"));
                    ptVl = pt.Substring(pt.IndexOf("|")+1);
                }
                if (inr.Length > 0)
                {
                    inrDt = inr.Substring(0,inr.IndexOf("|"));
                    inrVl = inr.Substring(inr.IndexOf("|")+1);
                }
                if (pt.Length > 0 || inr.Length > 0)
                {
                    if (ptDt == inrDt) ptinr = "PT/INR " + ptDt + ": " + ptVl + " / " + inrVl;
                    else
                    {
                        if (pt.Length > 0) ptinr = "PT " + ptDt + ": " + ptVl;
                        if (inr.Length > 0)
                        {
                            if (pt.Length > 0) ptinr = ptinr + "<br>";
                            ptinr = ptinr + "INR " + inrDt + ": " + inrVl;
                        }
                    }
                }
                Response.Write("<tr valign=top bgcolor="+bgColor+"><td align=center>" + cnt + "</td><td>" + rs["PatName"] + "</td>"+
                "<td><a target=_blank href="+maxUrl+"/heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/medHx.asp&ID="+patientId+"&Referral="+rs["ReferralID"]+"&MRN="+MRN+">"+MRN+"</a></td>"+
                "<td>" + function.trim12AM(rs["ReferralDate"].ToString()) + "</td>"+
                "<td>" + rs["HeartPatientStatus"] + "</td>"+
                "<td nowrap>" + rs["MechSptDevice"]);
                if (rs["InotropicSupport"].ToString().Length > 0) Response.Write("; "+rs["InotropicSupport"]);
                Response.Write("</td><td align=center>" + rs["LavareCycle"].ToString() + "</td>"+
                "<td nowrap>" + vadSpeed + tahBpm + "</td>"+
                "<td>" + function.trim12AM(rs["ImplantDate"].ToString()) + "</td>"+
                "<td>" + attendings + "</td><td>" + attendSurgs + "</td>"+
                "<td>" + dop + "</td>"+
                "<td>" + ptinr + "</td>"+
                "<td nowrap>" + inrGoal + "</td></tr>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table></center></body></html>");
            conn_max.Close();
            conn_max1.Close();
        }
        
        protected String getLab(String mcode,String eventCd,int labnum)
        {
            String result="";
            SqlCommand sql1 = new SqlCommand("SELECT EventDt,EventVal,eInd=''"+
            " FROM heartCE"+
            " WHERE PatientID = "+patientId+
            " AND Event = '"+mcode+"'"+
            " UNION SELECT EventDt,EventVal,eInd=' (ext)'"+
            " FROM heartCE"+
            " WHERE PatientID = "+patientId+
            " AND Event = '"+eventCd+"'"+
            " UNION SELECT EventDt=LabDate,EventVal=LabValue,eInd=' (ext)'"+
            " FROM LabValues"+
            " WHERE PatientID = "+patientId+
            " AND LabNum = "+labnum+
            " AND Len(LabValue) > 0"+
            " ORDER BY EventDt desc", conn_max1);
            SqlDataReader rs1 = sql1.ExecuteReader();
            if (rs1.Read()) result = function.trim12AM(rs1["EventDt"].ToString()) + (String)rs1["eInd"] + "|" + (String)rs1["EventVal"];
            rs1.Close();
            return result;
        }
    }
}