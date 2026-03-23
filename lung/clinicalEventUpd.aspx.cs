using System;
using System.Collections;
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

namespace TxEpic.max.lung
{
    public partial class clinicalEventUpd : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],eventId=Request["eventId"],eventDt="",conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],userJob=function.GetEmployeeInfo("Job",userId,"lung",conn_maxStr);
            String mySql,complication="",type="",typeOther="",treatment="",val,selected,htm,chk=" checked";
            DateTime updDt=DateTime.Now;
            bool biopsies=false,steroids=false,atg=false,rituxan=false,ivig=false,plasmapheresis=false,velcade=false;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            
            if (Request["btnSubmit"] == "Save")
            {
                if (eventId.Length == 0)
                {
            	    mySql = "INSERT INTO LungClinicalEvent (PatientID,EventDt,Complication,Type,TypeOther,Treatment,UpdBy,UpdDt,Biopsies,Steroids,ATG,Rituxan,IVIG,Plasmapheresis,Velcade) VALUES (" +
            	    patientId + ",'" +
            	    Request["eventDt"] + "','" +
            	    Request["complication"] + "','" +
            	    function.sqlStr(Request["type"]) + "','" +
            	    function.sqlStr(Request["typeOther"]) + "','" +
            	    function.sqlStr(Request["treatment"]) + "','" +
            	    userId + "','" +
            	    updDt + "'";
            	    if (Request["biopsies"] != null && Request["biopsies"] == "on") mySql = mySql + ",1";
            	    else mySql = mySql + ",0";
            	    if (Request["steroids"] != null && Request["steroids"] == "on") mySql = mySql + ",1";
            	    else mySql = mySql + ",0";
            	    if (Request["atg"] != null && Request["atg"] == "on") mySql = mySql + ",1";
            	    else mySql = mySql + ",0";
            	    if (Request["rituxan"] != null && Request["rituxan"] == "on") mySql = mySql + ",1";
            	    else mySql = mySql + ",0";
            	    if (Request["ivig"] != null && Request["ivig"] == "on") mySql = mySql + ",1";
            	    else mySql = mySql + ",0";
            	    if (Request["plasmapheresis"] != null && Request["plasmapheresis"] == "on") mySql = mySql + ",1";
            	    else mySql = mySql + ",0";
            	    if (Request["velcade"] != null && Request["velcade"] == "on") mySql = mySql + ",1";
            	    else mySql = mySql + ",0";
            	    sql = new SqlCommand(mySql+")",conn_max);
            	    sql.ExecuteNonQuery();
            	    Response.Redirect("clinicalEvents.aspx?ID=" + patientId);
            	}
            	else
            	{
            	    if (Request["eventDt"].Length > 0)
            	    {
            	        mySql = "UPDATE LungClinicalEvent SET" +
            	        " EventDt = '" + Request["eventDt"] + "'," +
            	        " Complication = '" + Request["Complication"] + "'," +
            	        " Type = '" + function.sqlStr(Request["type"]) + "'," +
            	        " TypeOther = '" + function.sqlStr(Request["typeOther"]) + "'," +
            	        " Treatment = '" + function.sqlStr(Request["treatment"]) + "'," +
            	        " UpdBy = '" + userId + "'," +
            	        " UpdDt = '" + updDt + "'";
            	        if (Request["biopsies"] != null && Request["biopsies"] == "on") mySql = mySql + ",Biopsies=1";
            	        else mySql = mySql + ",Biopsies=0";
            	        if (Request["steroids"] != null && Request["steroids"] == "on") mySql = mySql + ",Steroids=1";
            	        else mySql = mySql + ",Steroids=0";
            	        if (Request["atg"] != null && Request["atg"] == "on") mySql = mySql + ",ATG=1";
            	        else mySql = mySql + ",ATG=0";
            	        if (Request["rituxan"] != null && Request["rituxan"] == "on") mySql = mySql + ",Rituxan=1";
            	        else mySql = mySql + ",Rituxan=0";
            	        if (Request["ivig"] != null && Request["ivig"] == "on") mySql = mySql + ",IVIG=1";
            	        else mySql = mySql + ",IVIG=0";
            	        if (Request["plasmapheresis"] != null && Request["plasmapheresis"] == "on") mySql = mySql + ",Plasmapheresis=1";
            	        else mySql = mySql + ",Plasmapheresis=0";
            	        if (Request["velcade"] != null && Request["velcade"] == "on") mySql = mySql + ",Velcade=1";
            	        else mySql = mySql + ",Velcade=0";
            	        mySql = mySql + " WHERE PatientID = " + patientId +
            	        " AND eventId = " + eventId;
            	        sql = new SqlCommand(mySql,conn_max);
            	    }
            	    else
            	    {
            	        sql = new SqlCommand("DELETE FROM LungClinicalEvent" +
            	        " WHERE PatientID = " + patientId +
            	        " AND eventId = " + eventId, conn_max);            	    
            	    }
            	    sql.ExecuteNonQuery();
            	    Response.Redirect("clinicalEvents.aspx?ID=" + patientId);
            	}
            }
            if (Request["build"] != null)
            {
                if (Request["complication"] != null) complication = Request["complication"];
                if (Request["type"] != null) type = Request["type"];
            }
            else if (eventId.Length > 0)
            {
                sql = new SqlCommand("SELECT * FROM LungClinicalEvent" +
                " WHERE PatientID = " + patientId +
                " AND EventId = " + eventId, conn_max);
                rs = sql.ExecuteReader();
                rs.Read();
                complication = (String)rs["Complication"];
                eventDt = function.trim12AM(rs["eventDt"].ToString());
                type = rs["Type"].ToString();
                typeOther = rs["TypeOther"].ToString();
                treatment = rs["Treatment"].ToString();
                biopsies = (bool)rs["Biopsies"];
                steroids = (bool)rs["Steroids"];
                atg = (bool)rs["ATG"];
                rituxan = (bool)rs["Rituxan"];
                ivig = (bool)rs["IVIG"];
                plasmapheresis = (bool)rs["Plasmapheresis"];
                velcade = (bool)rs["Velcade"];
                rs.Close();
            }
            conn_max.Close();
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Communication</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<form action=clinicalEventUpd.aspx?ID=" + patientId + "&eventId=" + eventId + " method=post>\n" +
            "<input type=hidden name=complication value='" + complication + "'>" +
            "<input type=hidden name=type value='" + type + "'>" +
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n");
            
            val = "clinicalEventUpd.aspx?ID="+patientId+"&eventId="+eventId+"&build=1&complication=";
            Response.Write("<tr><td align=right><b>Complication:</td><td><select onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
            "<option value='"+val+"'>---- Select ----</option>\n");
            if (complication == "Hospitalization") selected = "selected";
            else selected = "";
            Response.Write("<option " + selected + " value='"+val+"Hospitalization'>Hospitalization</option>\n");
            if (complication == "Malignancy") selected = "selected";
            else selected = "";
            Response.Write("<option " + selected + " value='"+val+"Malignancy'>Malignancy</option>\n");
            if (complication == "Rejection") selected = "selected";
            else selected = "";
            Response.Write("<option " + selected + " value='"+val+"Rejection'>Rejection (not hospitalized)</option>\n");
            if (complication == "Airway Stenosis") selected = "selected";
            else selected = "";
            Response.Write("<option " + selected + " value='"+val+"Airway Stenosis'>Airway Stenosis</option></select></td></tr>\n");
            
            if (complication.Length > 0)
            {
                val = "clinicalEventUpd.aspx?ID="+patientId+"&eventId="+eventId+"&build=1&complication="+complication+"&type=";
                selected="";
                Response.Write("<tr><td align=right><b>Type:</td><td><select onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                "<option value='"+val+"'>---- Select ----</option>\n");
                if (complication == "Hospitalization")
                {
                    if (type == "Infection") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Infection'>Infection</option>\n");
                    if (type == "Rejection") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Rejection'>Rejection</option>\n");
                    if (type == "Other") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Other'>Other</option>\n");
                }
                else if (complication == "Malignancy")
                {
                    if (type == "Lymphoma") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Lymphoma'>Lymphoma</option>\n");
                    if (type == "Skin") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Skin'>Skin</option>\n");
                    if (type == "Breast") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Breast'>Breast</option>\n");
                    if (type == "Lung") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Lung'>Lung</option>\n");
                    if (type == "Colon") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Colon'>Colon</option>\n");
                    if (type == "Bone") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Bone'>Bone</option>\n");
                    if (type == "Other") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Other'>Other</option>\n");
                }
                else if (complication == "Rejection")
                {
                    if (type == "Acute") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Acute'>Acute</option>\n");
                    if (type == "AMR") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"AMR'>AMR</option>\n");
                }
                else if (complication == "Airway Stenosis")
                {
                    if (type == "Stent") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Stent'>Stent</option>\n");
                    if (type == "Stent Removal") selected = "selected";
                    else selected = "";
                    Response.Write("<option " + selected + " value='"+val+"Stent Removal'>Stent Removal</option>\n");
                }
                Response.Write("</select></td></tr>\n");
            }
            if (type.Length > 0)
            {
                Response.Write("<tr><td align=right><b>Event Date:</td><td><input type=text name=eventDt size=9 onBlur=\"validate_date(this,'Event Date')\" maxlength=10 value=" + eventDt + "></td></tr>\n");
                if (type == "Other") Response.Write("<tr><td align=right><b>Other Type:</td><td><input type=text size=35 maxlength=50 name=typeOther value=\"" + typeOther + "\"></td></tr>\n");
                else Response.Write("<input type=hidden name=typeOther>\n");               
                Response.Write("<tr valign=top><td align=right><b>Treatment:</td><td>");
                if ((complication == "Hospitalization" && type == "Rejection") || (complication == "Rejection" && type == "Acute"))
                {
                    htm = "Biopsies<input type=checkbox name=biopsies";
                    if (biopsies) htm = htm + chk;
                    htm = htm + ">&nbsp;&nbsp;&nbsp;Pulse Steroids<input type=checkbox name=steroids";
                    if (steroids) htm = htm + chk;
                    htm = htm + ">&nbsp;&nbsp;&nbsp;ATG<input type=checkbox name=atg";
                    if (atg) htm = htm + chk;
                    Response.Write(htm+"><br>");
                }
                else if (complication == "Rejection" && type == "AMR")
                {
                    htm = "Rituxan<input type=checkbox name=rituxan";
                    if (rituxan) htm = htm + chk;
                    htm = htm + ">&nbsp;&nbsp;&nbsp;IVIG<input type=checkbox name=ivig";
                    if (ivig) htm = htm + chk;
                    htm = htm + ">&nbsp;&nbsp;&nbsp;Plasmapheresis<input type=checkbox name=plasmapheresis";
                    if (plasmapheresis) htm = htm + chk;
                    htm = htm + ">&nbsp;&nbsp;&nbsp;Velcade<input type=checkbox name=velcade";
                    if (velcade) htm = htm + chk;
                    Response.Write(htm+"><br>");
                }
                Response.Write("<textarea style='font:10pt Arial' rows=4 cols=50 name=treatment>" + treatment + "</textarea></td></tr></table>\n");
                if (userJob == "Nurse") Response.Write("<br><input type=submit name=btnSubmit value=Save>");
            }
            Response.Write("</form></body></html>");
        }
    }
}