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

namespace TxEpic.max
{
    public partial class immunosup : System.Web.UI.Page
    {
        protected String patientId,app,user_job,user_id,user_pfx,labTable,organ,list,immunoMD,immunoType,max1Url;
        protected bool noImmunoChange,ImmunoChangeOnlyGenNeph;
        protected int cols;
        protected DateTime dt { get; set; }
        protected SqlConnection conn_max,conn_max1;
        protected SqlConnection conn_mindU,conn_mindH;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('immunosup.aspx?action=" + Request["action"] + "&labBegDt=" + Request["labBegDt"] + "&labEndDt=" + Request["labEndDt"] + "&monthsBack=" + Request["monthsBack"] + "&oldMonthsBack=" + Request["oldMonthsBack"] + "&colDt=" + Request["colDt"] + "&MRN=" + Request["MRN"] + "&ID=" + Request["ID"] + "&app=" + Request["app"] + "&labs=" + Request["labs"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String MRN = Request["MRN"].Replace("-", ""), sort = Request["sort"], mySel, mySql, tWorkup = "", tPreTxClinical = "", sPreTxClinical = "*", tPreTxHLA = "", qpagePatientInfoReferral = "", sTransplants = "", patName = "", birthDt = "", patType = "", patStatus = "", patGender = "", patAlert = "", patHPhone = "", patDueDate = "", patCPhone = "", patWPhone = "", referralId = "", referralReason = "", mcodes = "", labBegDt = "", labEndDt = "", result = "", immunoComment = "", liverCrossmatch = "", clinicRoadmap = "", immunoCommentDate = "", immunoCommentBy = "", LocalAppoint = "", MDImmunoFlag = "", immunoGoal = "";
            String diagnosis1 = "", diagnosis2 = "", praData = "", txId = "", txDate = "1/1/1900", donorCMV = "", donorEBV = "", donorHIV = "", donorHCV = "", donorHCVN = "", donorHBsag = "", donorHBcab = "", donorHLA = "", donorHighRiskViral = "", donorDCD = "", donorBrainDead = "", donorECD = "", recHLA = "", recTOXO = "", recCMV = "", recCMVIgG = "", recCMVIgM = "", recEBVIgG = "", recEBVIgM = "", recHIV = "", recHBsag = "", recHBcab = "", recHCab = "", txKidneyType = "", outsideTxOrgan="", txPancreasType = "";
            String conn_maxStr=(String)Session["conn_max"],lungType="",VCAOrgan="",labs="",updBy="",lastVisitDt="",apptBy,chk=" checked",htm="",cmvDt="";
            bool immunoWeekCMV=false,txLiver=false,txKidney=false,txPancreas=false,firstRec=true;
            DateTime minduDt=DateTime.Now,mindhDt=DateTime.Now,maxDt=DateTime.Now,dt=DateTime.Now,begDt=DateTime.Now.AddYears(1),endDt=DateTime.Now;
            int dcnt,monthsBack=0,reminderId,dCmvPos=0,dCmvNeg=0,rCmvPos=0,rCmvNeg=0;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlCommand sqlm,sqlm1;
            SqlDataReader rsm=null,rsm1=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (String)Session["conn_mindU"];
            conn_mindU.Open();
            conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (String)Session["conn_mindH"];
            conn_mindH.Open();
            patientId = Request["ID"];
            app = Request["app"];
            user_id = (String)Session["user_id"];
            user_job = function.GetEmployeeInfo("Job",user_id,app,conn_maxStr);
            user_pfx = function.GetEmployeeInfo("Prefixe",user_id,app,conn_maxStr);
            max1Url = (String)Session["max1Url"];
            noImmunoChange = true;
            ImmunoChangeOnlyGenNeph = true;
            cols = 1;
            
            if (app == "")
            {
                tWorkup = "Workup";
                qpagePatientInfoReferral = "qpagePatientInfoReferral";
            }
            else if (app == "lung")
            {
                tWorkup = "WorkupLung";
                qpagePatientInfoReferral = "qLungPagePatientInfoReferral";
                if (Request["labs"] == null)
                {
                    sql = new SqlCommand("SELECT isnull(immunoLabs,'All') FROM UserConfig WHERE UserLogin = '"+user_id+"'",conn_max);
                    rs = sql.ExecuteReader();
                    rs.Read();
                    labs = (String)rs[0];
                    rs.Close();
                }
                else
                {
                    labs = Request["labs"];
                    sql = new SqlCommand("UPDATE UserConfig SET immunoLabs = '" + labs + "' WHERE UserLogin = '"+user_id+"'",conn_max);
                    sql.ExecuteNonQuery();
                }
                if (Request["action"] == "AddCol" && Request["colDt"].Length > 0)
                {
                    sql = new SqlCommand("SELECT PatientID FROM LabValues"+
                    " WHERE PatientID = "+Request["ID"]+
                    " AND LabDate = '"+Request["colDt"]+"'",conn_max);
                    rs = sql.ExecuteReader();
                    if (!rs.Read())
                    {
                        rs.Close();
                        sql = new SqlCommand("INSERT INTO LabValues VALUES("+Request["ID"]+",1,'"+Request["colDt"]+"','','"+user_id+"<br>"+maxDt+"','')",conn_max);
                        sql.ExecuteNonQuery();
                    }
                    else rs.Close();
                    sql = new SqlCommand("SELECT PatientID FROM ImmunoReview"+
                    " WHERE PatientID = "+Request["ID"]+
                    " AND LabDate = '"+Request["colDt"]+"'",conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        mySql = "UPDATE ImmunoReview"+
                        " SET Removed = 0,RemovedLung = 0"+
                        " WHERE PatientId = "+Request["ID"]+
                        " AND LabDate = '"+Request["colDt"]+"'"+
                        " AND Origin = 'External'";
                    }
                    else
                    {
                        mySql = "INSERT INTO ImmunoReview (PatientID,LabDate,Origin,Removed,RemovedLiver,RemovedKP,RemovedLung,RemovedHeart)"+
                        " VALUES ("+Request["ID"]+",'"+Request["colDt"]+"','External',0,0,0,0,0)";
                    }
                    rs.Close();
                    sql = new SqlCommand(mySql,conn_max);
                    sql.ExecuteNonQuery();
                }
            }
            else if (app == "heart")
            {
                tWorkup = "WorkupHeart";
                qpagePatientInfoReferral = "qHeartPagePatientInfoReferral";
            }
            else if (app == "vca")
            {
                tWorkup = "WorkupVCA";
                qpagePatientInfoReferral = "qVCAPagePatientInfoReferral";
            }
            // get referral info
            sql = new SqlCommand("SELECT ReferralID, ReferralReason FROM " + tWorkup + " WHERE PatientID = " + patientId + " AND Status not in ('Inactive','In Workup','Activated') ORDER BY ReferralDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                referralId = rs["ReferralID"].ToString();
                referralReason = rs["ReferralReason"].ToString();
            }
            else
            {
                rs.Close();
                sql = new SqlCommand("SELECT ReferralID FROM " + tWorkup + " WHERE PatientID = " + patientId + " ORDER BY ReferralDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) referralId = rs["ReferralID"].ToString();
                else
                {
                    Response.Write("<b>No referral found.</b>");
                    rs.Close();
                    return;
                }
            }
            rs.Close();
            sql = new SqlCommand("EXEC " + qpagePatientInfoReferral + " @IDReferral = " + referralId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                patName = (String)rs["LastName"] + ", " + (String)rs["FirstName"];
                birthDt = function.trim12AM(rs["DOB"].ToString());
                patType = (String)rs["PatientType"];
                if (app == "") patStatus = (String)rs["PatientStatus"];
                patHPhone = rs["HomePhone"].ToString();
                patWPhone = rs["WorkPhone"].ToString();
                patCPhone = rs["CellPhone"].ToString();
                patGender = rs["Gender"].ToString();
                patAlert = rs["Alert"].ToString();
                patDueDate = rs["BabyDueDate"].ToString();
                organ = (String)rs["Organ"];
                immunoMD = rs["immunoMD"].ToString();
                immunoComment = rs["ImmunoComment"].ToString();
                liverCrossmatch = rs["LiverCrossmatch"].ToString();
                immunoCommentDate = function.trim12AM(rs["ImmunoCommentDate"].ToString());
                immunoCommentBy = rs["ImmunoCommentBy"].ToString();
                immunoGoal = rs["ImmunoGoal"].ToString();
                clinicRoadmap = rs["ClinicRoadmap"].ToString();
                LocalAppoint = rs["ReturnLocalNeph"].ToString();
                noImmunoChange = toBool(rs["NoImmunoChange"].ToString());
                ImmunoChangeOnlyGenNeph = toBool(rs["ImmunoChangeOnlyGenNeph"].ToString());
                immunoWeekCMV = toBool(rs["ImmunoWeekCMV"].ToString());
                MDImmunoFlag = rs["MDImmunoFlag"].ToString();
            }
            rs.Close();
            
            if (organ == "Liver")
            {
                tPreTxClinical = "PreTxLClinical";
                tPreTxHLA = "PreTxClinical";
                sTransplants = "LiverType,KidneyType,PancreasType,LungType='',HeartType='' FROM Transplants";
                list = "liver";
                immunoType = " AND LiverImmuno = 1";
            }
            
            else if (organ.IndexOf("Lung") > -1)
            {
                tPreTxClinical = "PreTxLungClinical";
                sPreTxClinical = "PrimDx,PrimDxSpecify,iipAIP=isnull(iipAIP,0),iipBOOP=isnull(iipBOOP,0),iipDIP=isnull(iipDIP,0),iipIPF=isnull(iipIPF,0),iipNIP=isnull(iipNIP,0),iipLIP=isnull(iipLIP,0),iipRB=isnull(iipRB,0)";
                tPreTxHLA = tPreTxClinical;
                sTransplants = "LiverType='',KidneyType='',PancreasType='',LungType,HeartType='' FROM LungTransplants";
                ImmunoChangeOnlyGenNeph = false;
                list = "lung";
                organ = "Lung";
            }
            else if (organ.IndexOf("Heart") > -1)
            {
                tPreTxClinical = "PreTxHeartClinical";
                tPreTxHLA = tPreTxClinical;
                sTransplants = "LiverType='',KidneyType='',PancreasType='',LungType='',HeartType FROM HeartTransplants";
                ImmunoChangeOnlyGenNeph = false;
                list = "heart";
                organ = "Heart";
            }
            else if (organ.IndexOf("VCA") > -1)
            {
                tPreTxClinical = "PreTxVCAClinical";
                sPreTxClinical = "PrimDx,PrimDxSpecify,iipAIP=isnull(iipAIP,0),iipBOOP=isnull(iipBOOP,0),iipDIP=isnull(iipDIP,0),iipIPF=isnull(iipIPF,0),iipNIP=isnull(iipNIP,0),iipLIP=isnull(iipLIP,0),iipRB=isnull(iipRB,0)";
                tPreTxHLA = tPreTxClinical;
                sTransplants = "LiverType='',KidneyType='',PancreasType='',LungType='',HeartType='' FROM VCATransplants";
                ImmunoChangeOnlyGenNeph = false;
                list = "vca";
                VCAOrgan = organ;
                organ = "VCA";
            }
            else
            {
                tPreTxClinical = "PreTxKPClinical";
                tPreTxHLA = "PreTxClinical";
                sTransplants = "LiverType,KidneyType,PancreasType,LungType='',HeartType='' FROM Transplants";
                list = "kp";
                immunoType = " AND KPImmuno = 1";
                
            }
            if (Request["list"] != null) list = Request["list"];
            
            
            // get pre-tx info

            if (patType == "Outside Tx")
            {
                diagnosis1 = referralReason;
                
            }
            else
            {
                sql = new SqlCommand("SELECT " + sPreTxClinical + " FROM " + tPreTxClinical + " WHERE ReferralID = " + referralId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (tPreTxClinical == "PreTxKPClinical")
                    {
                        diagnosis1 = rs["KPrimDx"] + " " + rs["KPrimDxSpecify"];
                        diagnosis2 = rs["PPrimDx"] + " " + rs["PPrimDxSpecify"];
                        praData = "CPRA = " + rs["CPRA"] + ", Class1 = " + rs["PRAClass1"] + ", Class2 = " + rs["PRAClass2"];

                        sql1 = new SqlCommand("SELECT PrimDx, PrimDxSpecify, SecDx, SecDxSpecify, OtherDx, PreTxClinical.ReferralID FROM PreTxLClinical INNER JOIN PreTxClinical ON PreTxClinical.ReferralID=PreTxLClinical.ReferralID " +
                            " WHERE PreTxClinical.PatientID = " + patientId + " ORDER BY PreTxClinical.ReferralID desc", conn_max1);
                        rs1 = sql1.ExecuteReader();
                        if (rs1.Read())
                        {
                            diagnosis1 = diagnosis1 + "<br>" + rs1["PrimDx"] + " " + rs1["PrimDxSpecify"];
                            diagnosis2 = diagnosis2 + "<br>" + rs1["SecDx"] + " " + rs1["SecDxSpecify"] + " " + rs1["OtherDx"];
                        }
                        rs1.Close();
                        
                    }
                    else if (app == "lung")
                        diagnosis1 = function.getDx(rs["PrimDx"].ToString(), rs["PrimDxSpecify"].ToString(), (bool)rs["iipAIP"], (bool)rs["iipBOOP"], (bool)rs["iipDIP"], (bool)rs["iipIPF"], (bool)rs["iipNIP"], (bool)rs["iipLIP"], (bool)rs["iipRB"]);
                    else if (app == "vca")
                    {
                        if ((String)rs["PrimDx"] == "Other") diagnosis1 = (String)rs["PrimDxSpecify"];
                        else diagnosis1 = (String)rs["PrimDx"];
                    }
                    else if (tPreTxClinical == "PreTxHeartClinical")
                    {
                        diagnosis1 = rs["PrimDx"] + " " + rs["PrimDxSpecify"];
                    }
                    else if (tPreTxClinical == "PreTxLClinical")
                    {
                        diagnosis1 = rs["PrimDx"] + " " + rs["PrimDxSpecify"];
                        diagnosis2 = rs["SecDx"] + " " + rs["SecDxSpecify"] + " " + rs["OtherDx"];

                        sql1 = new SqlCommand("SELECT KPrimDx, KPrimDxSpecify, PPrimDx, PPrimDxSpecify, OtherDx, PreTxClinical.ReferralID FROM PreTxKPClinical INNER JOIN PreTxClinical ON PreTxClinical.ReferralID=PreTxKPClinical.ReferralID " +
                            " WHERE PreTxClinical.PatientID = " + patientId + " ORDER BY PreTxClinical.ReferralID desc", conn_max1);
                        rs1 = sql1.ExecuteReader();
                        if (rs1.Read())
                        {
                            diagnosis1 = diagnosis1 + "<br>" + rs1["KPrimDx"] + " " + rs1["KPrimDxSpecify"];
                            diagnosis2 = diagnosis2 + "<br>" + rs1["PPrimDx"] + " " + rs1["PPrimDxSpecify"] + " " + rs1["OtherDx"];
                        }
                        rs1.Close();
                        
                    }

                }
                rs.Close();
            }
            sql = new SqlCommand("SELECT * FROM " + tPreTxHLA + " WHERE ReferralID = " + referralId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read()) recHLA = "A" + rs["HLAA1"] + " A" + rs["HLAA2"] + " B" + rs["HLAB1"] + " B" + rs["HLAB2"] + " DR" + rs["HLADR1"] + " DR" + rs["HLADR2"];
            rs.Close();
            
            // get transplant info
            sql = new SqlCommand("SELECT TxID,TxDate," + sTransplants + " WHERE PatientID = " + patientId + " ORDER BY TxDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                txId = rs["TxID"].ToString();
                txDate = rs["TxDate"].ToString();
                txKidneyType = rs["KidneyType"].ToString();
                txPancreasType = rs["PancreasType"].ToString();
                txLiver = toBool(rs["LiverType"].ToString());
                txKidney = toBool(rs["KidneyType"].ToString());
                txPancreas = toBool(rs["PancreasType"].ToString());
            }
            else
            {
                txId = "0";
                txLiver = false;
                txKidney = false;
                txPancreas = false;
                rs.Close();
                sql = new SqlCommand("SELECT TxDate, Organ FROM listAnniversaryOutsideTx WHERE PatientID = " + patientId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    txDate = rs["TxDate"].ToString();
                    outsideTxOrgan = rs["Organ"].ToString();
                    if (outsideTxOrgan == "Liver") txLiver = true;
                    if (outsideTxOrgan == "Kidney") txKidney = true;
                }
            }
            rs.Close();
            
            

            if (txLiver)
            {
                sql = new SqlCommand("SELECT * FROM TxLClinical WHERE TxID = " + txId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    donorCMV = rs["LCMV"].ToString();
                    donorEBV = rs["LEBV"].ToString();
                    donorHIV = rs["LHIV"].ToString();
                    donorHCV = rs["LHCV"].ToString();
                    donorHBsag = rs["LHBsAgV"].ToString();
                    donorHBcab = rs["LHBcAbV"].ToString();
                    donorHighRiskViral = rs["LHighRiskDonorViral"].ToString();
                    donorHLA = "A" + rs["LHLAA1"] + " A" + rs["LHLAA2"] + " B" + rs["LHLAB1"] + " B" + rs["LHLAB2"] + " DR" + rs["LHLADR1"] + " DR" + rs["LHLADR2"];
                    if (toBool(rs["Asystole"].ToString()) == true) donorDCD = "Yes";
                    else donorDCD = "";
                    if (toBool(rs["BrainDeath"].ToString()) == true) donorBrainDead = "Yes";
                    else donorBrainDead = "";
                    if (toBool(rs["ExpandedDonor"].ToString()) == true) donorECD = "Yes";
                    else donorECD = "";
                }
                rs.Close();
            }
            else if (txKidney)
            {
                sql = new SqlCommand("SELECT * FROM TxKClinical WHERE TxID = " + txId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    donorCMV = rs["KCMV"].ToString();
                    donorEBV = rs["KEBV"].ToString();
                    donorHIV = rs["KHIV"].ToString();
                    donorHCV = rs["KHCV"].ToString();
                    donorHBsag = rs["KHBsAgV"].ToString();
                    donorHBcab = rs["KHBcAbV"].ToString();
                    donorHighRiskViral = rs["KHighRiskDonorViral"].ToString();
                    donorHLA = "A" + rs["KHLAA1"] + " A" + rs["KHLAA2"] + " B" + rs["KHLAB1"] + " B" + rs["KHLAB2"] + " DR" + rs["KHLADR1"] + " DR" + rs["KHLADR2"];
                    if (toBool(rs["Asystole"].ToString()) == true) donorDCD = "Yes";
                    else donorDCD = "";
                    if (toBool(rs["BrainDeath"].ToString()) == true) donorBrainDead = "Yes";
                    else donorBrainDead = "";
                    if (toBool(rs["ExpandedDonor"].ToString()) == true) donorECD = "Yes";
                    else donorECD = "";
                }
                rs.Close();
            }
            else if (app == "lung")
            {
                sql = new SqlCommand("SELECT * FROM LungTransplants WHERE TxID = " + txId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    lungType = rs["LungType"].ToString();
                    donorCMV = rs["LCMV"].ToString();
                    donorEBV = rs["LEBV"].ToString();
                    donorHCV = rs["LHCV"].ToString();
                    donorHCVN = rs["LHCVN"].ToString();
                    donorHBsag = rs["LHBsAgV"].ToString();
                    donorHBcab = rs["LHBcAbV"].ToString();
                    donorHighRiskViral = rs["LHighRiskDonorViral"].ToString();
                    donorHLA = "A" + rs["LHLAA1"] + " A" + rs["LHLAA2"] + " B" + rs["LHLAB1"] + " B" + rs["LHLAB2"] + " DR" + rs["LHLADR1"] + " DR" + rs["LHLADR2"];
                    if (toBool(rs["Asystole"].ToString()) == true) donorDCD = "Yes";
                    else donorDCD = "";
                    if (toBool(rs["BrainDeath"].ToString()) == true) donorBrainDead = "Yes";
                    else donorBrainDead = "";
                    if (toBool(rs["ExpandedDonor"].ToString()) == true) donorECD = "Yes";
                    else donorECD = "";
                }
                rs.Close();
            }
            else if (app == "heart")
            {
                sql = new SqlCommand("SELECT * FROM HeartTransplants WHERE TxID = " + txId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    donorCMV = rs["LCMV"].ToString();
                    donorEBV = rs["LEBV"].ToString();
                    donorHCV = rs["LHCV"].ToString();
                    donorHBsag = rs["LHBsAgV"].ToString();
                    donorHBcab = rs["LHBcAbV"].ToString();
                    donorHighRiskViral = rs["LHighRiskDonorViral"].ToString();
                    donorHLA = "A" + rs["LHLAA1"] + " A" + rs["LHLAA2"] + " B" + rs["LHLAB1"] + " B" + rs["LHLAB2"] + " DR" + rs["LHLADR1"] + " DR" + rs["LHLADR2"];
                    if (toBool(rs["Asystole"].ToString()) == true) donorDCD = "Yes";
                    else donorDCD = "";
                    if (toBool(rs["BrainDeath"].ToString()) == true) donorBrainDead = "Yes";
                    else donorBrainDead = "";
                    if (toBool(rs["ExpandedDonor"].ToString()) == true) donorECD = "Yes";
                    else donorECD = "";
                }
                rs.Close();
            }
            else if (app == "vca")
            {
                sql = new SqlCommand("SELECT * FROM VCATransplants WHERE TxID = " + txId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    donorCMV = rs["LCMV"].ToString();
                    donorEBV = rs["LEBV"].ToString();
                    donorHCV = rs["LHCV"].ToString();
                    donorHBsag = rs["LHBsAgV"].ToString();
                    donorHBcab = rs["LHBcAbV"].ToString();
                    donorHighRiskViral = rs["LHighRiskDonorViral"].ToString();
                    donorHLA = "A" + rs["LHLAA1"] + " A" + rs["LHLAA2"] + " B" + rs["LHLAB1"] + " B" + rs["LHLAB2"] + " DR" + rs["LHLADR1"] + " DR" + rs["LHLADR2"];
                    if (toBool(rs["Asystole"].ToString()) == true) donorDCD = "Yes";
                    else donorDCD = "";
                    if (toBool(rs["BrainDeath"].ToString()) == true) donorBrainDead = "Yes";
                    else donorBrainDead = "";
                    if (toBool(rs["ExpandedDonor"].ToString()) == true) donorECD = "Yes";
                    else donorECD = "";
                }
                rs.Close();
            }
            else
            {
                sql = new SqlCommand("SELECT * FROM TxPClinical WHERE TxID = " + txId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    donorCMV = rs["PCMV"].ToString();
                    donorEBV = rs["PEBV"].ToString();
                    donorHIV = rs["PHIV"].ToString();
                    donorHCV = rs["PHCV"].ToString();
                    donorHBsag = rs["PHBsAgV"].ToString();
                    donorHBcab = rs["PHBcAbV"].ToString();
                    donorHighRiskViral = rs["PHighRiskDonorViral"].ToString();
                    if (toBool(rs["PAsystole"].ToString()) == true) donorDCD = "Yes";
                    else donorDCD = "";
                    if (toBool(rs["PBrainDeath"].ToString()) == true) donorBrainDead = "Yes";
                    else donorBrainDead = "";
                    if (toBool(rs["PExpandedDonor"].ToString()) == true) donorECD = "Yes";
                    else donorECD = "";
                }
                rs.Close();
            }
            sql = new SqlCommand("SELECT * FROM IDClinical WHERE PatientID = " + patientId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                recCMV = rs["CMVAb"].ToString();
                recCMVIgG = rs["CMVIgG"].ToString();
                recCMVIgM = rs["CMVIgM"].ToString();
                recEBVIgG = rs["EBVIgG"].ToString();
                recEBVIgM = rs["EBVIgM"].ToString();
                recTOXO = rs["Toxoplasma"].ToString();
                recHIV = rs["HIVScreening"].ToString();
                recHBsag = rs["HBsag"].ToString();
                recHBcab = rs["HBcab"].ToString();
                recHCab = rs["HCab"].ToString();
            }
            rs.Close();

            // display pat hdr
            if (txDate != "1/1/1900") txDate = function.trim12AM(txDate);
            else txDate = "";
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Immunosup MD Review</title></head>\n" +
            "<table width=800 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>\n" +
            "<tr><td><b>" + patName + "&nbsp;&nbsp;" + MRN + "</td><td><b>" + patType + " " + txDate + "<br>" + patStatus + "</td><td><b>DOB " + birthDt + "</td><td>" +
            "<input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr><td><font size=-1><b>Home Phone " + patHPhone + "&nbsp;&nbsp;</td><td><font size=-1><b>Work Phone " + patWPhone + "</td><td><font size=-1><b>Cell Phone " + patCPhone + "</td><td>" +
            "</td></tr>\n");
            if (app == "")
            {
                Response.Write("<tr><td colspan=4 align=center><font size=-1 color=red><b>" + patAlert + "</td></tr>\n");
            }
             Response.Write("<tr><td colspan=4><hr noshade size=1></td></tr></table>\n");
            
            // display Diagnosis
            Response.Write("<li><b>Diagnosis:</b> <font color=red>" + diagnosis1 + " " + diagnosis2 + "</font></li>\n");

            if (app == "lung")
            {
                Response.Write("<table border=0 cellpadding=2 cellspacing=0><tr valign=top><td style='font:10pt Arial'>\n" +
                "<li><b>Lung Tx:</b> <font color=purple>" + lungType + "</font></li>\n");
            }
            else if (app == "vca") Response.Write("<li><b>Organ:</b> <font color=purple>" + VCAOrgan + "</font></li>\n");
            
            // display CMV Status
            Response.Write("<li><b>CMV Status: <font color=orange>");
            if (app == "lung" || app == "vca")
            {
                if (donorCMV.Length > 0)
                {
                    Response.Write("Donor " + donorCMV + "&nbsp;&nbsp;");
                    if (donorCMV.ToLower().IndexOf("pos") > -1) dCmvPos = 1;
                    else if (donorCMV.ToLower().IndexOf("neg") > -1) dCmvNeg = 1;
                }
                result = function.GetLabCMV(MRN,patientId,conn_mindU,conn_mindH,conn_max);
                if (result == "Positive")
                {
                    Response.Write("Recipient Positive");
                    rCmvPos = 1;
                }
                else if (result.Length > 0)
                {
                    Response.Write("Recipient " + result);
                    if (result.ToLower().IndexOf("neg") > -1) rCmvNeg = 1;
                }
            }
            else if (recCMV.Length > 0 || recCMVIgG.Length > 0)
            {
            	if (recCMV == "Positive" || recCMVIgG == "Positive") Response.Write("Recipient Positive");
            	else Response.Write("Recipient Negative");
                if (donorCMV.Length > 0) Response.Write(", Donor " + donorCMV);
                if (immunoWeekCMV) Response.Write("<font size=3>&nbsp;&nbsp;&nbsp;&nbsp;NEEDS WEEKLY CMV</font>");
            }            
            Response.Write("</font></b></li>\n");
            
            // display EBV Status
            Response.Write("<li><b>EBV Status: <font color=orange>");
            if (app == "lung" || app == "vca")
            {
                if (donorEBV.Length > 0) Response.Write("Donor " + donorEBV + "&nbsp;&nbsp;");
                else Response.Write("Donor UNK&nbsp;&nbsp;");
                result = function.GetLab(MRN,patientId,"EBVIGG","71",conn_mindU,conn_mindH,conn_max);
                if (result.ToLower().IndexOf("pos") > -1) Response.Write("Recipient Positive");
                else if (result.Length > 0) Response.Write("Recipient " + result);
            }
            else
            {
                if (recEBVIgG.Length > 0) Response.Write("Recipient EBVIgG " + recEBVIgG);
                if (donorEBV.Length > 0) Response.Write(", Donor " + donorEBV);
                else Response.Write(", Donor UNK");
            }
            Response.Write("</font></b></li>\n");

            if (app == "heart")
            {
                // display Toxoplasma Status
                Response.Write("<li><b>Toxoplasma Status: <font color=orange>");
                if (recTOXO.Length > 0) Response.Write("Recipient " + recTOXO);
                Response.Write("</font></b></li>\n");

                // display HIV Status
                Response.Write("<li><b>HIV Status: <font color=orange>");
                if (recHIV.Length > 0) Response.Write("Recipient " + recHIV);
                if (donorHIV.Length > 0) Response.Write(", Donor " + donorHIV);
                if (immunoWeekCMV) Response.Write("<font size=3>&nbsp;&nbsp;&nbsp;&nbsp;NEEDS WEEKLY CMV</font>");
                Response.Write("</font></b></li>\n");

                // display HepB Status
                Response.Write("<li><b>HepB Status: <font color=orange>");
                if (recHBsag.Length > 0) Response.Write("Recipient HBsag " + recHBsag);
                if (recHBcab.Length > 0) Response.Write(", Recipient HBcab " + recHBcab);
                if (donorHBsag.Length > 0) Response.Write(", Donor HBsag " + donorHBsag);
                if (donorHBcab.Length > 0) Response.Write(", Donor HBcab " + donorHBcab);
                Response.Write("</font></b></li>\n");

                // display HepC Status
                Response.Write("<li><b>HepC Status: <font color=orange>");
                if (recHCab.Length > 0) Response.Write("Recipient " + recHCab);
                if (donorHCV.Length > 0) Response.Write(", Donor " + donorHCV);
                Response.Write("</font></b></li>\n");
            }


            if (app == "")
            {
                // display Toxoplasma Status
                if (recTOXO == "Positive") Response.Write("<li><b>Toxoplasma Status: Recipient " + recTOXO + "</b></li>\n");
               
                
                // display HIV Status
                if (recHIV == "Positive") Response.Write("<li><b>HIV Status: Recipient " + recHIV + ", Donor " + donorHIV + "</b></li>\n");
                
                
                // display HepB Status
                Response.Write("<li><b>HepB Status: <font color=orange>");
                if (recHBsag.Length > 0) Response.Write("Recipient HBsag " + recHBsag);
                if (recHBcab.Length > 0) Response.Write(", Recipient HBcab " + recHBcab);
                if (donorHBsag.Length > 0) Response.Write(", Donor HBsag " + donorHBsag);
                if (donorHBcab.Length > 0) Response.Write(", Donor HBcab " + donorHBcab);
                Response.Write("</font></b></li>\n");
            
                // display HepC Status
                Response.Write("<li><b>HepC Status: <font color=orange>");
                if (recHCab.Length > 0) Response.Write("Recipient " + recHCab);
                if (donorHCV.Length > 0) Response.Write(", Donor " + donorHCV);
                Response.Write("</font></b></li>\n");
            }
            // display High Risk Donor for Viral Disease Status
            if (donorHighRiskViral == "Yes") Response.Write("<li><b>High Risk Donor for Viral Disease Status: <font color=orange>" + donorHighRiskViral + "</font></b></li>\n");
            
            if (app != "lung" && app != "vca")
            {
                // display Donor type for Viral Disease Status
                if (txPancreasType.Length > 0) Response.Write("<li><b>" + txPancreasType + " Pancreas Transplant on " + txDate + "</b></li>\n");
                if (txKidneyType.Length > 0) Response.Write("<li><b>" + txKidneyType + " Kidney Transplant on " + txDate + "</b></li>\n");
                if (patType == "Outside Tx")
                {
                    sql = new SqlCommand("SELECT * FROM PreviousTX WHERE PatientID = " + patientId + " ORDER BY TxDate desc", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                     {
                         Response.Write("<li><b>Outside Tx: " + rs["Organ"] + " on " + function.trim12AM(rs["TxDate"].ToString()) + ", " + rs["Comments"] + "</b></li>\n");    
                       
                      }
                     rs.Close();
                  }
                    
                if (donorECD == "Yes") Response.Write("<li><b>ECD: <font color=orange>" + donorECD + "</font></b></li>\n");
                if (donorBrainDead == "Yes") Response.Write("<li><b>Brain Dead: <font color=orange>" + donorBrainDead + "</font></b></li>\n");
                if (donorDCD == "Yes") Response.Write("<li><b>DCD: <font color=orange>" + donorDCD + "</font></b></li>\n");              
            }
            else if (app == "lung") Response.Write("<li><b>Donor Hepatitis C Antibody <font color=orange>" + donorHCV + "</font> / NAT <font color=orange>" + donorHCVN + "</font></b></li>\n");
            
            // display PRA Data
            if (praData.Length > 0) Response.Write("<li><b>PRA Data:</b> " + praData + "</li>\n");
            
            // display HLA Matching
            if (txKidney && (donorHLA.Length > 0 || recHLA.Length > 0)) Response.Write("<li><b>HLA Matching:</b> Donor " + donorHLA + ", Recipient " + recHLA + "</li>\n");
            
            // display Other Stent
            sql = new SqlCommand("SELECT * FROM max_adm.qJStentIn" +
            " WHERE PatientID = " + patientId +
            " ORDER BY TxDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                Response.Write("<li><b>Stent:</b> #JStents " + rs["#JStents"]);
                if (rs["StentToFoley"].ToString() == "Yes") Response.Write(", sutured to Foley");
            }
            rs.Close();
            sql = new SqlCommand("SELECT * FROM max_adm.qJStentAdded" +
            " WHERE PatientID = " + patientId +
            " ORDER BY EventDate asc", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read()) Response.Write(", " + rs["Type"].ToString() +" "+ function.trim12AM(rs["EventDate"].ToString()));
            rs.Close();

            if (txKidney)
            {
                // display induction therapy table
                sql = new SqlCommand("SELECT DISTINCT StartDate FROM Immunosup WHERE PatientID = " + patientId + " AND Induction = 1 ORDER BY StartDate ", conn_max);
                rs = sql.ExecuteReader();
                if (rs.HasRows)
                {
                    Response.Write("<li><b>Induction:</b><br>\n" +
                    "<table border=1 cellpadding=1 cellspacing=0 style='font:10pt Arial'>\n" +
                    "<tr><td align=center bgcolor=#dbdbdb><font size=-1>Date</td>");
                    List<immunosup> inductions = new List<immunosup>();
                    while (rs.Read())
                    {
                        Response.Write("<td align=center><font size=-1>" + function.trim12AM(rs["StartDate"].ToString()) + "</td>");
                        inductions.Add(new immunosup { dt = (DateTime)rs["StartDate"] });
                    }
                    rs.Close();
                    Response.Write("</tr>\n");

                    sql = new SqlCommand("SELECT DISTINCT Immuno FROM Immunosup WHERE PatientID = " + patientId + " AND Induction = 1 ORDER BY Immuno", conn_max);
                    rs = sql.ExecuteReader();
                    while (rs.Read())
                    {
                        Response.Write("<tr><td align=center bgcolor=#dbdbdb><font size=-1>" + rs["Immuno"].ToString() + "</td>");
                        foreach (var induction in inductions)
                        {
                            sql1 = new SqlCommand("SELECT Dose FROM Immunosup" +
                            " WHERE PatientID = " + patientId +
                            " AND Induction = 1" +
                            " AND Immuno = '" + rs["Immuno"].ToString() + "'" +
                            " AND StartDate = '" + induction.dt + "'", conn_max1);
                            rs1 = sql1.ExecuteReader();
                            if (rs1.Read()) Response.Write("<td align=center><font size=-1>" + rs1["Dose"].ToString() + "</td>");
                            else Response.Write("<td>&nbsp</td>");
                            rs1.Close();
                        }
                        Response.Write("</tr>\n");
                    }
                    Response.Write("</table></li>\n");
                }
                rs.Close();

                // display Rejection
                Response.Write("<li><b>Last Event of Rejection:</b> ");
                sql = new SqlCommand("SELECT * FROM Events" +
                " WHERE PatientID = " + patientId +
                " AND (Treatment = 'Rejection'" +
                " OR Type like '%Rejection%')" +
                " ORDER BY EventDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write(rs["Type"] + " on " + function.trim12AM(rs["EventDate"].ToString()));
                rs.Close();
                Response.Write("</li>\n");

                // display Protocols
                Response.Write("<li><b>Research Protocols:</b> <font color=green>");
                sql = new SqlCommand("SELECT * FROM Protocols" +
                " WHERE PatientID = " + patientId +
                " AND (StopDate is null " +
                " OR StopDate >  '" + DateTime.Now + "')" +
                " ORDER BY StartDate desc", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read()) Response.Write(function.trim12AM(rs["StartDate"].ToString()) + " - " + function.trim12AM(rs["StopDate"].ToString()) + " " + rs["Purpose"] + " " + rs["Type"] + "<br>\n");
                rs.Close();
                Response.Write("</font></li>\n");

                //display DSA/AlloSure
                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND Results is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>DSA: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["Results"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND AlloSureResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>AlloSure: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["AlloSureResults"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND ProsperaResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>Prospera: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["ProsperaResults"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND TrugrafResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>Trugraf: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["TrugrafResults"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND TRACResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>TRAC: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["TRACResults"] + "<br></font></li>\n");
                rs.Close();

                // display Comment
                //Response.Write("<li><b>Comment:</b> <font color=blue>" + immunoComment + "</font></li>\n");
            }
            if (app == "lung" || app == "vca")
            {
                // display Rejections
                Response.Write("<li><b>Rejections:</b> ");
                sql = new SqlCommand("SELECT * FROM " + app + "ClinicalEvent" +
                " WHERE PatientID = " + patientId +
                " AND (Complication = 'Rejection'" +
                " OR Type = 'Rejection')" +
                " ORDER BY EventDt desc", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if ((String)rs["Complication"] == "Rejection") Response.Write(rs["Type"]);
                    else Response.Write(rs["Complication"]);
                    Response.Write(" on " + function.trim12AM(rs["EventDt"].ToString()) + "<br>");
                }
                rs.Close();
                Response.Write("</li>\n");
                
                // display CMV Treatment
                Response.Write("<li><b>CMV Treatment:</b> ");
                sql = new SqlCommand("SELECT * FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND Immuno in ('Gancyclovir','Valgancyclovir')" +
                " AND StartDate <= '" + DateTime.Now + "'" +
                " AND isnull(StopDate,'12/31/9999') > '" + DateTime.Now + "'", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("Yes");
                else Response.Write("No");
                rs.Close();
                Response.Write("</li>\n");
                
                // display Malignancies
                Response.Write("<li><b>Malignancies:</b> ");
                sql = new SqlCommand("SELECT * FROM " + app + "ClinicalEvent" +
                " WHERE PatientID = " + patientId +
                " AND Complication = 'Malignancy'" +
                " ORDER BY EventDt desc", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read()) Response.Write(rs["Type"] + " on " + function.trim12AM(rs["EventDt"].ToString()) + "<br>");
                rs.Close();
                Response.Write("</li>\n");
                
                // display Infections
                Response.Write("<li><b>Infections:</b> ");
                sql = new SqlCommand("SELECT * FROM  " + app + "ClinicalEvent" +
                " WHERE PatientID = " + patientId +
                " AND Complication = 'Hospitalization'" +
                " AND Type = 'Infection'" +
                " ORDER BY EventDt desc", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read()) Response.Write(function.trim12AM(rs["EventDt"].ToString()) + "<br>");
                rs.Close();
                Response.Write("</li>\n");
            }            
            if (app != "")
            {
                //display DSA
                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND Results is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>DSA: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["Results"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND AlloSureResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>AlloSure: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["AlloSureResults"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND ProsperaResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>Prospera: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["ProsperaResults"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND TrugrafResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>Trugraf: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["TrugrafResults"] + "<br></font></li>\n");
                rs.Close();

                sql = new SqlCommand("SELECT * FROM DSAResults WHERE PatientID = " + patientId + " AND TRACResults is not null ORDER BY SampleDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>TRAC: </b> <font color=green>" + function.trim12AM(rs["SampleDate"].ToString()) + ": " + rs["TRACResults"] + "<br></font></li>\n");
                rs.Close();

                // display Comment
                Response.Write("<li><b>Comment:</b> <font color=blue>" + immunoComment + "</font></li>\n");

                // display Immuno Goals
                Response.Write("<li><b>Immuno Goals:</b> <font color=blue>");
                Response.Write(immunoGoal + "</font></li>\n");
            }
            if ((app == "") && ((txLiver) || (list == "liver")))
            {
                // display Crossmatch
                Response.Write("<form action=medCommentUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post><input type=hidden name=uptCrossmatch value=1 >" +
                        "<li><b>Crossmatch: </b><br><textarea name=txtLiverCrossmatch rows=2 cols=100 style='font:8pt Arial'>" + liverCrossmatch + "</textarea>");
                if (user_job == "Nurse" || user_job == "MD" || user_job == "Pharm" || user_job == "PCC")
                {
                    Response.Write("<input type=submit value=Update>\n");
                }
                Response.Write("</form>\n");
                
                
                // display Protocols
                sql = new SqlCommand("SELECT * FROM Protocols" +
                " WHERE PatientID = " + patientId +
                " AND (StopDate is null " +
                " OR StopDate >  '" + DateTime.Now + "')" +
                " ORDER BY StartDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<li><b>Research Protocols:</b> " + function.trim12AM(rs["StartDate"].ToString()) + " - " + function.trim12AM(rs["StopDate"].ToString()) + " " + rs["Purpose"] + " " + rs["Type"] + "<br>\n");
                while (rs.Read()) Response.Write(function.trim12AM(rs["StartDate"].ToString()) + " - " + function.trim12AM(rs["StopDate"].ToString()) + " " + rs["Purpose"] + " " + rs["Type"] + "<br>\n");
                rs.Close();
                
                // display Immuno roadmap
                Response.Write("<li><b>Immunosup Roadmap:</b>\n");
                Response.Write("<table border=1 cellpadding=1 cellspacing=0 style='font:10pt Arial'>\n" );

                //display Induction plan
                sql = new SqlCommand("SELECT * FROM ImmunoInductionPlan" +
                " WHERE PatientID = " + patientId +
                " ORDER BY InductionDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<tr><td  bgcolor=#A9F5D0><font size=-1>Induction</td><td ><font size=-1>" + rs["TherapyName"].ToString() + ": <i>" + rs["PlanRationale"].ToString() + "</i></td></tr>\n");
                rs.Close();
                
                // display induction therapy table
                sql = new SqlCommand("SELECT DISTINCT StartDate FROM Immunosup WHERE PatientID = " + patientId + " AND Induction = 1 ORDER BY StartDate ", conn_max);
                rs = sql.ExecuteReader();
                if (rs.HasRows)
                {
                    Response.Write("<tr><td  bgcolor=#A9F5D0><font size=-1>Induction</td><td ><table border=1 cellpadding=1 cellspacing=0 style='font:10pt Arial'>\n" +
                    "<tr><td align=center ><font size=-1>Date</td>");
                    List<immunosup> inductions = new List<immunosup>();
                    while (rs.Read())
                    {
                        Response.Write("<td align=center><font size=-1>" + function.trim12AM(rs["StartDate"].ToString()) + "</td>");
                        inductions.Add(new immunosup { dt = (DateTime)rs["StartDate"] });
                    }
                    rs.Close();
                    Response.Write("</tr>\n");

                    sql = new SqlCommand("SELECT DISTINCT Immuno FROM Immunosup WHERE PatientID = " + patientId + " AND Induction = 1 ORDER BY Immuno", conn_max);
                    rs = sql.ExecuteReader();
                    while (rs.Read())
                    {
                        Response.Write("<tr><td align=center ><font size=-1>" + rs["Immuno"].ToString() + "</td>");
                        foreach (var induction in inductions)
                        {
                            sql1 = new SqlCommand("SELECT Dose FROM Immunosup" +
                            " WHERE PatientID = " + patientId +
                            " AND Induction = 1" +
                            " AND Immuno = '" + rs["Immuno"].ToString() + "'" +
                            " AND StartDate = '" + induction.dt + "'", conn_max1);
                            rs1 = sql1.ExecuteReader();
                            if (rs1.Read()) Response.Write("<td align=center><font size=-1>" + rs1["Dose"].ToString() + "</td>");
                            else Response.Write("<td>&nbsp</td>");
                            rs1.Close();
                        }
                        Response.Write("</tr>\n");
                    }
                    Response.Write("</table></td></tr>\n");
                }
                rs.Close();
                

                //display Rejection treatment plan
                sql = new SqlCommand("SELECT * FROM ImmunoRejectionPlan" +
                " WHERE PatientID = " + patientId +
                " ORDER BY StartTreatDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<tr><td bgcolor=#F5A9A9>Rejection Treatment</td><td><font size=-1>" + function.trim12AM(rs["StartTreatDate"].ToString()) + ": <i>" + rs["TreatmtName"].ToString() + "</i>; ");
                
                while (rs.Read()) Response.Write("<font size=-1>" + function.trim12AM(rs["StartTreatDate"].ToString()) + ": <i>" + rs["TreatmtName"].ToString() + "</i>; ");
                if (rs.Read()) Response.Write("</td></tr>");
                rs.Close();


                // display Rejection Events
                sql = new SqlCommand("SELECT * FROM Events" +
                " WHERE PatientID = " + patientId +
                " AND (Treatment = 'Rejection'" +
                " OR Type like '%Rejection%')" +
                " ORDER BY EventDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("<tr><td bgcolor=#F5A9A9>Rejection Events</td><td><font size=-1>" + function.trim12AM(rs["EventDate"].ToString()) + ": <i>" + rs["Type"].ToString() + "</i>; ");
                while (rs.Read()) Response.Write("<font size=-1>" + function.trim12AM(rs["EventDate"].ToString()) + ": <i>" + rs["Type"].ToString() + "</i>; ");
                if (rs.Read()) Response.Write("</td></tr>");
                rs.Close();

                

                //display Maintenance treatment plan

                sql = new SqlCommand("SELECT TOP(3) * FROM ImmunoMaintPlan" +
                " WHERE PatientID = " + patientId +
                " ORDER BY StartMaintPlan desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    Response.Write("<tr><td bgcolor=#A9D0F5>Maintenance Plan</td><td><font size=-1>" + function.trim12AM(rs["StartMaintPlan"].ToString()) + ": <i>" + rs["MaintPlanName"].ToString() + " (");
                    if (rs["Med1"].ToString().Length > 0) Response.Write(rs["Med1"].ToString() + " Goal = " + rs["Med1Goal"].ToString() + " ");
                    if (rs["Med2"].ToString().Length > 0) Response.Write(", " + rs["Med2"].ToString() + " Goal = " + rs["Med2Goal"].ToString() + " ");
                    if (rs["Med3"].ToString().Length > 0) Response.Write(", " + rs["Med3"].ToString() + " Goal = " + rs["Med3Goal"].ToString() + " ");
                    Response.Write(")</i>; " + rs["MaintPlanRationale"].ToString() + "<br> ");
                    if (rs["PredTaperPlan"].ToString().Length > 0) Response.Write("Pred taper plan: " + rs["PredTaperPlan"].ToString() + "<br> ");
                    
                }
                while (rs.Read())
                {
                    Response.Write(function.trim12AM(rs["StartMaintPlan"].ToString()) + ": <i>" + rs["MaintPlanName"].ToString() + " (");
                    if (rs["Med1"].ToString().Length > 0) Response.Write(rs["Med1"].ToString() + " Goal = " + rs["Med1Goal"].ToString() + " ");
                    if (rs["Med2"].ToString().Length > 0) Response.Write(", " + rs["Med2"].ToString() + " Goal = " + rs["Med2Goal"].ToString() + " ");
                    if (rs["Med3"].ToString().Length > 0) Response.Write(", " + rs["Med3"].ToString() + " Goal = " + rs["Med3Goal"].ToString() + " ");
                    Response.Write(")</i>; " + rs["MaintPlanRationale"].ToString() + "<br> ");
                    if (rs["PredTaperPlan"].ToString().Length > 0) Response.Write("Pred taper plan: " + rs["PredTaperPlan"].ToString() + "<br> ");
                }
                if (rs.Read()) Response.Write("</td></tr>");
                rs.Close();

                // display Goal/Comment from Medication screen
                if (immunoGoal.Length > 0) Response.Write("<tr><td bgcolor=#A9D0F5>Maintenance Plan</td><td><font size=-1>Immuno goal: " + immunoGoal + "</td></tr>");
                Response.Write("</table>\n");

                // display Clinical roadmap
                if (clinicRoadmap.Length > 0) Response.Write("<li><b>Clinical Roadmap: </b><br>" + clinicRoadmap.Replace("\n","<br>") + "</li>\n");

                //display and update Medication comment only for Liver program, Immuno flag and pregnancy info
                Response.Write("<form action=medCommentUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post><input type=hidden name=uptCrossmatch value=0 >" +
                        "<li><b>Comment: </b><br><textarea name=txtImmunoComment rows=3 cols=120 style='font:8pt Arial'>" + immunoComment + "</textarea>");
                Response.Write("<li><b>Priority Immuno Flag:</b>\n" +
                "<input type=checkbox name=txtMDImmunoFlag value='red' ");
                if (MDImmunoFlag == "red") Response.Write("checked");
                Response.Write("><font color=red><b>Yes</b></font>");

                if (patGender == "F")
                {
                    Response.Write("<li><b>Is Patient Currently Pregnant:</b>\n" +
                    "<input type=checkbox name=txtMDImmunoFlag value='purple' ");
                    if (MDImmunoFlag == "purple") Response.Write("checked");
                    Response.Write("><font color=mediumpurple><b>Yes</b></font> Due Date: <input type=text name=txtBabyDueDate size=8 onBlur=\"validate_date(this,'Due Date')\" value=" + patDueDate + ">");

                }
                else Response.Write("<input type=hidden name=txtBabyDueDate value='' >");
                
                if (user_job == "Nurse" || user_job == "MD" || user_job == "Pharm" || user_job == "PCC")
                    {
                        Response.Write("<br><input type=submit value=Update>\n");
                    }
                    if (immunoComment.Length > 0) Response.Write("<font size=-2><i>updated by " + immunoCommentBy + " " + immunoCommentDate + "</i></font>");
                    Response.Write("</form>\n");



            }
            // display Next Appointment
            mySql = "SELECT apptDt = min(appt_start_dttm)" +
            " FROM appt_sch" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND appt_poc in ('046','079','536','538','535','545','564','565','534','544','537')" +
            " AND appt_start_dttm > '"+ DateTime.Now +"'" +
            " AND rev_status = 'A'" +
            " AND appt_status = 'SCH'";
            sqlm = new SqlCommand(mySql, conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read() && rsm["apptDt"].ToString().Length > 0) Response.Write("<li><b>Next Appointment:</b> <font color=blue>" + rsm["apptDt"].ToString() + "</font></li>\n");
            rsm.Close();

           
            if ((txKidney) || (list == "kp"))
            {
                //display and update Creatinine Baseline only for KP program
                Response.Write("<form action=crBaselineUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post>" +
                "<table border=1 cellpadding=1 cellspacing=0 style='font:8pt Arial'>\n" +
                "<tr ><td align=center><b>Cr Baseline</td><td align=center><b>LastChangedBy</td></tr>\n" +
                "<tr><td align=center><input type=text size=10 maxlength=10 name=CrBaselineValue style='font:8pt Arial'></td>");
                if (user_job == "Nurse" || user_job == "MD") 
                {
                    Response.Write("<td align=center><input type=submit name=btnSubmit value=SaveNew></td></tr></form>\n");
                }
                else
                {
                    Response.Write("<td>&nbsp;</td></tr></form>\n");
                }                
                sql = new SqlCommand("SELECT * FROM max_adm.CrBaseline" +
                " WHERE PatientID = " + patientId +
                " ORDER BY DateBaseline desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    Response.Write("<tr><td align=center>" + rs["CrBaselineValue"] + "</td><td>" + rs["DateBaseline"] + " by " + rs["StartedBy"] + "</td></tr>\n");
                    
                }
                rs.Close();               
                Response.Write("</table>\n");

                //display and update Immuno flag ofr MD  and  KP program
                Response.Write("<form action=crBaselineUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post>" +
                "<li><b>MD Immuno Flag:</b>\n" +
                "<input type=checkbox name=txtMDImmunoFlag value='red' ");
                if (MDImmunoFlag == "red") Response.Write("checked");
                Response.Write("><font color=red>Yes</font> <input type=checkbox name=txtMDImmunoFlag value='green'");
                if (MDImmunoFlag == "green") Response.Write("checked");
                Response.Write("><font color=green>No</font> ");
                                       
                if (user_job == "MD")
                {
                    Response.Write(" <input type=submit name=btnSubmit value=SaveFlag></li></form>\n");
                }
                else
                {
                    Response.Write("</li></form>\n");
                } 

            }
            if (app == "lung")
            {
                Response.Write("</td><td><form action=remindUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post>" +
                "<table border=1 cellpadding=1 cellspacing=0 style='font:8pt Arial'>\n" +
                "<tr bgcolor=yellow><td align=center><b>Date</td><td align=center><b>Reminder</td><td align=center><b>Done</td></tr>\n" +
                "<tr><td><input type=text size=10 maxlength=10 name=ReminderDate style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>" +
                "<td><input type=text size=75 name=Reminder style='font:8pt Arial'></td><td>&nbsp;</td></tr>\n");

                sql = new SqlCommand("SELECT * FROM LungReminders" +
                " WHERE PatientID = " + patientId +
                " ORDER BY ReminderDate,ReminderID", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reminderId = (int)rs["ReminderID"];
                    Response.Write("<tr><td><input type=text size=10 maxlength=10 name=ReminderDate" + reminderId + " style='font:8pt Arial' value='" + function.trim12AM(rs["ReminderDate"].ToString()) + "' onBlur=\"validate_date(this,'Date')\"></td>" +
                    "<td><input type=text size=75 name=Reminder" + reminderId + " style='font:8pt Arial' value=\"" + rs["Reminder"] + "\"></td>" +
                    "<td><input type=checkbox name=Done" + reminderId + "></td></tr>\n");
                }
                rs.Close();
                Response.Write("</table>\n");
                if (user_job == "Nurse") Response.Write("<input type=submit value=Save style='font:8pt Arial'>\n");
                Response.Write("</form>\n");
                if (txDate.Length > 0 && Convert.ToDateTime(txDate) >= Convert.ToDateTime("1/1/2017"))
                {
                    if (dCmvPos == 1 && rCmvNeg == 1) cmvDt = String.Format("{0:MM/dd/yyyy}",Convert.ToDateTime(txDate).AddMonths(6));
                    else if ((dCmvNeg == 1 || dCmvPos == 1) && rCmvPos == 1) cmvDt = String.Format("{0:MM/dd/yyyy}",Convert.ToDateTime(txDate).AddMonths(3));
                    
                    if (cmvDt.Length > 0)
                    {
                        sql = new SqlCommand("SELECT * FROM PatientDemographic" +
                        " WHERE PatientID = " + patientId +
                        " AND isnull(cmvDt,'1/1/1900') != '" + cmvDt + "'", conn_max);
                        rs = sql.ExecuteReader();
                        if (rs.Read())
                        {
                            Response.Write("<form action='cmvUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + "&cmvDt=" + cmvDt + "' method=post>\n" +
                            "<table border=0 cellpadding=1 cellspacing=0 style='font:8pt Arial' bgcolor=#dbdbdb>\n" +
                            "<tr><td>CMV Monitoring: <a href='" + max1Url + "vbs/lung/patient/cmvMonitor.asp?ID=" + patientId + "&txDt=" + txDate + "&cmvDt=" + cmvDt + "' target=_blank>" + cmvDt + "</a>" +
                            "&nbsp;&nbsp;Done<input type=checkbox name=cmvDone>");
                            if (user_job == "Nurse") Response.Write(" <font size=1><input type=submit value=Save style='font:8pt Arial'>");
                            Response.Write("</td></tr></table></form>");
                        }
                        rs.Close();                        
                    }
                }
                Response.Write("</td></tr>\n");
                
            	// get last visit date
                sql = new SqlCommand("SELECT w.PatientID" +
                " FROM WorkupLung w,LungAttendings a" +
                " WHERE w.PatientID = " + patientId +
                " AND w.ReferralID = " + referralId +
                " AND w.SurgeonUPIN = a.UPIN" +
                " AND a.Name = 'Raghu'", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) mySql = " AND c.code_descr in ('LUNG POST TRANSPLANT','SCCA-IDS-INPATIENT PHARMACY SE','UWMC INTERSTITIAL LUNG DISEASE')";
                else mySql = " AND c.code_descr = 'LUNG POST TRANSPLANT'";
                rs.Close();
                
            	sqlm = new SqlCommand("SELECT sv_dt" +
            	" FROM sv s,dd_code c" +
            	" WHERE s.pat_no = '" + MRN + "'" +
            	" AND s.clinic_cd = c.code_value" +
            	" AND c.attr_name = 'CAD-PV1-3.1'" + mySql +
            	" ORDER BY s.sv_dt desc", conn_mindU);
            	rsm = sqlm.ExecuteReader();
            	if (rsm.Read()) lastVisitDt = function.trimTime(rsm["sv_dt"].ToString());
            	rsm.Close();
            	
            	if (lastVisitDt.Length > 0)
            	{
                    mySql = "SELECT * FROM LungAppt" +
                    " WHERE PatientID = " + patientId +
                    " AND ReferralID = " + referralId +
                    " AND Done = 0";
                    sql = new SqlCommand(mySql, conn_max);
                    rs = sql.ExecuteReader();
                    if (!rs.Read())
                    {
                        sql1 = new SqlCommand("INSERT INTO LungAppt (PatientID,ReferralID) VALUES (" + patientId + "," + referralId + ")", conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                    rs.Close();
                    sql = new SqlCommand(mySql, conn_max);
                    rs = sql.ExecuteReader();
                    rs.Read();
                    apptBy = rs["ApptBy"].ToString();
                    Response.Write("<td><form action=apptUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&Referral=" + referralId + "&apptId=" + rs["ApptID"] + "&app=" + app + "&labs=" + labs + " method=post>\n" +
                    "<input type=hidden name=lastVisitDt value='" + lastVisitDt + "'><input type=hidden name=apptBy value='" + apptBy + "'>\n" +
                    "<table border=1 cellpadding=1 cellspacing=0 style='font:8pt Arial'>\n" +
                    "<tr bgcolor=lightyellow><td align=center><b>Last Visit</td><td align=center><b>Due to Return</td>");
                    if (apptBy != "") Response.Write("<td align=center><b>Scheduled Appt</td>");
                    Response.Write("<td align=center><b>TELEMED</td><td align=center><b>MD</td><td align=center><b>Labs</td><td align=center><b>Comments</td></tr>\n" +
                    "<tr valign=center><td align=center>" + lastVisitDt + "</td><td align=center nowrap>");
                    if (apptBy == "")
                    {
                        Response.Write("<input type=text size=1 maxlength=3 name=dueWeeks style='font:8pt Arial' value='" + rs["DueWeeks"] + "' onkeypress='return isNumericKey(event)'>weeks" +
                        " <input type=text size=1 maxlength=3 name=dueMonths style='font:8pt Arial' value='" + rs["DueMonths"] + "' onkeypress='return isNumericKey(event)'>months<br>");
                    }
                    Response.Write(function.trim12AM(rs["DueDate"].ToString()) + "</td>");
                    if (apptBy != "") Response.Write("<td align=center>" + function.trim12AM(rs["ApptDate"].ToString()) + "<br>by " + apptBy + "</td>");
                    Response.Write("<td align=center");
                    if (rs["telemed"].ToString() == "True") Response.Write(" bgcolor=yellow");
                    Response.Write("><input type=checkbox name=telemed");
                    if (rs["telemed"].ToString() == "True") Response.Write(" checked");
                    Response.Write("></td><td><select name=apptMD style='font:8pt Arial'><option value='TX MD'></option>\n<option value='TX MD'");
                    if (rs["apptMD"].ToString() == "TX MD") Response.Write(" selected");
                    Response.Write(">TX MD</option>\n");
                    sql1 = new SqlCommand("SELECT Name,UPIN FROM LungAttendings WHERE Surgeon <> 1 AND PostTx = 1 AND Inactive=0 ORDER BY Name", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    while (rs1.Read())
                    {
                        Response.Write("<option value=" + rs1["UPIN"]);
                        if ((String)rs1["UPIN"] == rs["apptMD"].ToString()) Response.Write(" selected");
                        Response.Write(">" + rs1["Name"] + "</option>\n");
                    }
                    rs1.Close();                    
                    Response.Write("</select></td>");
                    if (apptBy == "")
                    {
                        htm = "TAC<input type=checkbox name=TAC";
                        if ((bool)rs["TAC"]) htm = htm + chk;
                        htm = htm + "> CSA<input type=checkbox name=CSA";
                        if ((bool)rs["CSA"]) htm = htm + chk;
                        htm = htm + "> SIRO<input type=checkbox name=SIRO";
                        if ((bool)rs["SIRO"]) htm = htm + chk;
                        htm = htm + "> BMP<input type=checkbox name=BMP";
                        if ((bool)rs["BMP"]) htm = htm + chk;
                        htm = htm + "> CBD<input type=checkbox name=CBD";
                        if ((bool)rs["CBD"]) htm = htm + chk;
                        htm = htm + "> LFT<input type=checkbox name=LFT";
                        if ((bool)rs["LFT"]) htm = htm + chk;
                        htm = htm + "> <br>CMV<input type=checkbox name=CMV";
                        if ((bool)rs["CMV"]) htm = htm + chk;
                        htm = htm + "> EBV<input type=checkbox name=EBV";
                        if ((bool)rs["EBV"]) htm = htm + chk;
                        htm = htm + "> POSA<input type=checkbox name=POSA";
                        if ((bool)rs["POSA"]) htm = htm + chk;
                        htm = htm + "> VORI<input type=checkbox name=VORI";
                        if ((bool)rs["VORI"]) htm = htm + chk;
                        Response.Write("<td nowrap>" + htm + "> Other <input type=text style='font:8pt Arial' name=other value='" + rs["Other"] + "' size=7 maxlength=50></td>");
                    }
                    else
                    {
                        if ((bool)rs["TAC"]) htm = ", TAC";
                        if ((bool)rs["CSA"]) htm = htm + ", CSA";
                        if ((bool)rs["SIRO"]) htm = htm + ", SIRO";
                        if ((bool)rs["BMP"]) htm = htm + ", BMP";
                        if ((bool)rs["CBD"]) htm = htm + ", CBD";
                        if ((bool)rs["LFT"]) htm = htm + ", LFT";
                        if ((bool)rs["CMV"]) htm = htm + ", CMV";
                        if ((bool)rs["EBV"]) htm = htm + ", EBV";
                        if ((bool)rs["POSA"]) htm = htm + ", POSA";
                        if ((bool)rs["VORI"]) htm = htm + ", VORI";
                        if (rs["Other"].ToString().Length > 0) htm = htm + ", " + rs["Other"];
                        if (htm.Length > 0) htm = htm.Substring(2);
                        Response.Write("<td>" + htm + "</td>");
                    }
                    Response.Write("<td><textarea style='font:8pt Arial' rows=2 cols=20 name=comment>" + rs["Comment"].ToString() + "</textarea></td></tr></table>\n");
                    if (user_job == "Nurse") Response.Write("<font size=1><input type=submit name=btnSubmit value='Save' style='font:8pt Arial'> " + rs["updBy"] + " " + rs["updDt"]);
                    Response.Write("</form></td>");
                }
                Response.Write("</tr></table>\n");
                rs.Close();
            }
            // get mcodes
            sql = new SqlCommand("SELECT distinct mcode FROM " + app + "LabCode WHERE LabNum > 0" + immunoType, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read()) mcodes = mcodes + ",'" + rs["mcode"].ToString().Replace(",","','") + "'";
            rs.Close();
            mcodes = mcodes.Substring(1);
            
            if (Request["action"] == "FromTo")
            {
                labBegDt = Request["labBegDt"].Trim();
                labEndDt = Request["labEndDt"].Trim();
            }
            else
            {
            	if (Request["action"] == "Back" || app == "") dcnt = 1;
            	else dcnt = 9;
            	
                for (int d = 0; d < dcnt; d++)
                {
                    // get max UWMC lab date
                    mySql = "SELECT isnull(max(l.collect_dttm),'1/1/1900')" +
                    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                    " WHERE i1.id = '" + MRN + "'" +
                    " AND i1.ent_id = i2.ent_id" +
                    " AND i2.id = l.pat_no" +
                    " AND l.test_mcode in (" + mcodes + ")" +
                    " AND l.result_status in ('F','P')" +
                    " AND l.collect_dttm < '" + begDt + "'";
                    sqlm = new SqlCommand(mySql, conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (rsm.Read()) minduDt = (DateTime)rsm[0];
                    rsm.Close();

                    // get max HMC lab date
                    sqlm = new SqlCommand(mySql, conn_mindH);
                    rsm = sqlm.ExecuteReader();
                    if (rsm.Read()) mindhDt = (DateTime)rsm[0];
                    rsm.Close();

                    // get max External lab date
                    sql = new SqlCommand("SELECT isnull(max(l.LabDate),'1/1/1900')" +
                    " FROM LabValues l," + app + "LabCode c" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate < '" + begDt + "'" +
                    " AND l.LabNum = c.LabNum" + immunoType, conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read()) maxDt = (DateTime)rs[0];
                    rs.Close();
                    
                    if (app == "heart")
                    {
                    	// get max Biopsy lab date
                    	sql = new SqlCommand("SELECT isnull(max(BiopsyDt),'1/1/1900')" +
                    	" FROM HeartBiopsies" +
                    	" WHERE PatientID = " + patientId +
                    	" AND BiopsyDt < '" + begDt + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read()) dt = (DateTime)rs[0];
                    	rs.Close();
                    	if (dt > maxDt) maxDt = dt;
                    }
                    else if (app == "lung")
                    {
                    	// get max PFT lab date
                    	sql = new SqlCommand("SELECT isnull(max(TestDate),'1/1/1900')" +
                    	" FROM LungPostTxPFTs" +
                    	" WHERE PatientID = " + patientId +
                    	" AND TestDate < '" + begDt + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read()) dt = (DateTime)rs[0];
                    	rs.Close();
                    	if (dt > maxDt) maxDt = dt;
                    }
                    if (minduDt >= mindhDt && minduDt > maxDt) begDt = minduDt;
                    else if (mindhDt >= minduDt && mindhDt > maxDt) begDt = mindhDt;
                    else begDt = maxDt;
                    if (d == 0) endDt = begDt;
                }
            	if (Request["action"] == "Back")
            	{
            	    monthsBack = Convert.ToInt32(Request["monthsBack"].Trim()) + Convert.ToInt32(Request["oldMonthsBack"]);
                    if (monthsBack > 0) begDt = endDt.AddMonths(-monthsBack);
            	}
                else if (app == "")
                {
                    begDt = endDt.AddDays(-10);
                    // get latest reviewed lab date
                    sql = new SqlCommand("SELECT a.LabDate FROM ImmunoReview a" +
                    " WHERE a.PatientID = " + patientId  +
                    " AND a.ReviewDate = (SELECT max(b.ReviewDate) FROM ImmunoReview b WHERE a.PatientID = b.PatientID)",conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                    	if (organ == "Liver") begDt = (DateTime)rs["LabDate"];
                    	else if ((DateTime)rs["LabDate"] < begDt) begDt = (DateTime)rs["LabDate"];
                    }
                    rs.Close();
                }
                labBegDt = begDt.ToString();
                labEndDt = endDt.ToString();
            }
            labBegDt = function.trimTime(labBegDt);
            labEndDt = function.trimTime(labEndDt);
            
            // load UWMC labs
            labTable = "#lab_"+user_id+"_"+DateTime.Now.Hour+"_"+DateTime.Now.Minute+"_"+DateTime.Now.Second;
            
            mySel = "SELECT DISTINCT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,'')),r.abn_flag,b.result_status,origin=cast('UWMC' as varchar(8)),upd_by=cast('' as varchar(50))";
            mySql = " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
            " LEFT JOIN lab_result_txt t" +
            " ON r.pat_no = t.pat_no" +
            " AND r.lab_result_seq = t.lab_result_seq" +
            " AND t.lab_result_txt_order = 0" +
            " AND t.note_no = 0," +
            " mcode m" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = b.pat_no" +
            " AND b.collect_dttm between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND b.result_status in ('F','P')" +
            " AND b.pat_no = r.pat_no" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode in (" + mcodes + ")";
            if (app == "") mySql = mySql + " AND isnull(b.specimen_type,'') in ('Urine','Urine, Clean Catch','Urine, Catheterized','')";
            sqlm = new SqlCommand(mySel + " INTO " + labTable + mySql, conn_mindU);
            sqlm.ExecuteNonQuery();
            
            // load HMC labs
            sqlm = new SqlCommand("CREATE TABLE " + labTable + "_dt (collect_dttm datetime)", conn_mindH);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm FROM " + labTable, conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                sqlm = new SqlCommand("INSERT INTO " + labTable + "_dt VALUES('" + rsm["collect_dttm"] + "')", conn_mindH);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            sqlm = new SqlCommand(mySel + mySql + " AND EXISTS (SELECT * FROM " + labTable + "_dt d WHERE b.collect_dttm = d.collect_dttm)", conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else result = "null";
                sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rsm["mcode"] + "','" + rsm["collect_dttm"] + "'," + result + ",'" + rsm["result_txt"].ToString().Replace("'","''") + "','" + rsm["abn_flag"] + "','" + rsm["result_status"] + "','" + rsm["origin"] + "','')", conn_mindU);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            sqlm = new SqlCommand(mySel.Replace("UWMC","HMC") + mySql + " AND NOT EXISTS (SELECT * FROM " + labTable + "_dt d WHERE b.collect_dttm = d.collect_dttm)", conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else result = "null";
                sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rsm["mcode"] + "','" + rsm["collect_dttm"] + "'," + result + ",'" + rsm["result_txt"].ToString().Replace("'","''") + "','" + rsm["abn_flag"] + "','" + rsm["result_status"] + "','" + rsm["origin"] + "','')", conn_mindU);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            
            // load External labs
            sql = new SqlCommand("SELECT DISTINCT c.mcode,l.LabDate,l.LabValue,l.EntryBy" +
            " FROM LabValues l," + app + "LabCode c" +
            " WHERE l.PatientID = " + patientId +
            " AND l.LabDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND l.LabNum = c.LabNum" + immunoType, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                foreach (string mcode in rs["mcode"].ToString().Split(','))
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + mcode + "','" + rs["LabDate"] + "',null,'" + rs["LabValue"] + "','','','External','" + rs["EntryBy"] + "')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
            }
            rs.Close();
            
            if (app == "heart")
            {
                // load Biopsy labs
                sql = new SqlCommand("SELECT * FROM HeartBiopsies" +
                " WHERE PatientID = " + patientId +
                " AND BiopsyDt between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
                " AND BiopsyCode not in ('Comments','Entered By')", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rs["BiopsyCode"] + "','" + rs["BiopsyDt"] + "',null,'" + rs["BiopsyValue"].ToString().Replace("'","''") + "','','','External','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
            }
            else if (app == "lung")
            {
                // load PFT labs
                sql = new SqlCommand("SELECT * FROM LungPostTxPFTs" +
                " WHERE PatientID = " + patientId +
                " AND TestDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (rs["FEV1FVC"].ToString().Length > 0)
                    {
                        sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FEV1FVC','" + rs["TestDate"] + "',null,'" + rs["FEV1FVC"] + "','','','External','')", conn_mindU);
                        sqlm.ExecuteNonQuery();
                    }
                    if (rs["FEV1"].ToString().Length > 0)
                    {
                        sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FEV1','" + rs["TestDate"] + "',null,'" + rs["FEV1"]+"/"+rs["FEV1Percent"].ToString() + "%','','','External','')", conn_mindU);
                        sqlm.ExecuteNonQuery();
                    }
                    if (rs["FVC"].ToString().Length > 0)
                    {
                        sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FVC','" + rs["TestDate"] + "',null,'" + rs["FVC"]+"/"+rs["FVCPercent"].ToString() + "%','','','External','')", conn_mindU);
                        sqlm.ExecuteNonQuery();
                    }
                    if (rs["FEF"].ToString().Length > 0)
                    {
                        sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FEF','" + rs["TestDate"] + "',null,'" + rs["FEF"]+"/"+rs["FEFPercent"].ToString() + "%','','','External','')", conn_mindU);
                        sqlm.ExecuteNonQuery();
                    }
                    if (rs["TLC"].ToString().Length > 0)
                    {
                        sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('TLC','" + rs["TestDate"] + "',null,'" + rs["TLC"]+"/"+rs["TLCPercent"].ToString() + "%','','','External','')", conn_mindU);
                        sqlm.ExecuteNonQuery();
                    }
                    if (rs["RV"].ToString().Length > 0)
                    {
                        sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('RV','" + rs["TestDate"] + "',null,'" + rs["RV"]+"/"+rs["RVPercent"].ToString() + "%','','','External','')", conn_mindU);
                        sqlm.ExecuteNonQuery();
                    }
                    if (rs["DLCO"].ToString().Length > 0)
                    {
                        sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('DLCO','" + rs["TestDate"] + "',null,'" + rs["DLCO"]+"/"+rs["DLCOPercent"].ToString() + "%','','','External','')", conn_mindU);
                        sqlm.ExecuteNonQuery();
                    }
                }
            }
            else if (app == "")
            {
                sql = new SqlCommand("SELECT DISTINCT BiopsyDate,Rejection" +
                " FROM Biopsy" +
                " WHERE PatientID = " + patientId +
                " AND BiopsyDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
                " AND Rejection <> ''", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('Rejection','" + rs["BiopsyDate"] + "',null,'" + rs["Rejection"] + "','','','UWMC','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
            }
            rs.Close();
            sqlm = new SqlCommand("CREATE INDEX " + labTable + "_idx ON " + labTable + " (mcode,collect_dttm)", conn_mindU);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("DROP TABLE " + labTable + "_dt", conn_mindH);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("CREATE TABLE " + labTable + "_dt (collect_dttm datetime,origin varchar(8))", conn_mindH);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm,origin FROM " + labTable + " ORDER BY collect_dttm desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                sqlm = new SqlCommand("INSERT INTO " + labTable + "_dt VALUES('" + rsm["collect_dttm"] + "','" + rsm["origin"] + "')", conn_mindH);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            
            // display lab hdr
            Response.Write("<br><br><table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n<tr valign=top>");
            if (app == "lung")
            {
                Response.Write("<td><SELECT onchange='location.href=this.options[this.selectedIndex].value;'>" +
                "<OPTION VALUE=immunosup.aspx?process=1&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=All>All</OPTION>" +
                "<OPTION VALUE=immunosup.aspx?process=1&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=Immunosup");
                if (labs == "Immunosup") Response.Write(" selected");
                Response.Write(">Immunosup</OPTION></SELECT></td>");
            }
            Response.Write("<td nowrap><form action=immunosup.aspx?process=1&action=FromTo&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post name=immunosupDt>&nbsp;" +
            "<b>Labs from <input type=text name=labBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + labBegDt + "> " +
            "to <input type=text name=labEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + labEndDt + "> " +
            "<input type=submit name=btnSubmit value=Submit></form></td>" +
            "<td width=25></td><td><form action=immunosup.aspx?process=1&action=Back&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post name=mthBk onSubmit='return ValidateForm(this)'>" +
            "Go <input type=text name=monthsBack size=1 value=" + Request["monthsBack"] + "> Months " +
            "<input type=submit name=btnSubmit value=Back><input type=hidden name=oldMonthsBack value=" + monthsBack + "></form></td>" +
            "<td width=50></td><td><input type=button value='View Friendly Labs' onclick=\"window.open('" + max1Url + "vbs/"+app+"/reports/printFriendlyLabs.asp?MRN=" + MRN + "&ID=" + patientId + "&labBegDt=" + labBegDt + "&labEndDt=" + labEndDt + "')\"></td>");
            if (app == "lung") Response.Write("<td width=50></td><td><input type=button value='View Summary' onclick=\"window.open('rpt/lungImmunosup.aspx?process=1&action=FromTo&MRN=" + MRN + "&ID=" + patientId + "&app=lung&labs=Immunosup&labBegDt=" + labBegDt + "&labEndDt=" + labEndDt + "')\"></td>");
            Response.Write("</tr></table>\n" +
            "<form action=immunosupSave.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&sort=" + Request["sort"] + "&list=" + list + " method=post>\n" +
            "<input type=hidden name=txLiver value="+ Convert.ToInt32(txLiver) +"><table cellpadding=0 cellspacing=0 style='font:8pt Arial'>\n");
            if ((app == "lung" || app == "vca") && (bool)Session["FullAccess"]) Response.Write("<tr><td><input type=submit value=Save> <input type=reset value=Reset></td><td width=25></td>");
            Response.Write("</tr></table>\n");
            if (app != "lung")
            {
                sqlm = new SqlCommand("SELECT * FROM " + labTable + " WHERE result_status = 'P'", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write("<br>Refrain from review of <font color=red><b>Pending</b></font> Internal Labs until finalized.");
                rsm.Close();
            }
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm,origin FROM " + labTable, conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read()) ++cols;
            rsm.Close();
            if (cols > 100)
            {
                Response.Write("<p><font color=red size=+1>Please narrow your date range, because lab dates exceed maximum of 100 per screen.</p></body></html>");
                return;
            }
            // display lab dates
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr><td align=center bgcolor=lightyellow>Date</td>");
            
            if (app == "") updBy = ",upd_by";
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm,origin"+updBy+" FROM " + labTable + " ORDER BY collect_dttm desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                Response.Write("<td align=center nowrap>" + function.trim12AM(rsm["collect_dttm"].ToString()) + "<br>" + rsm["origin"]);
                if (app == "" && rsm["origin"].ToString() == "External")
                {
                   updBy = rsm["upd_by"].ToString();
                   Response.Write("<br>entered " + updBy.Substring(updBy.IndexOf(">")+1));
                }
                Response.Write("</td>");
            }
            rsm.Close();
            Response.Write("</tr>\n");
            // display labs
            if (app == "lung")
            {
                if (labs == "Immunosup")
                {
                    Response.Write(getLabs("Admin"));
                    Response.Write(getLabs("Immunosuppression"));
                    Response.Write(getLabs("Chemistry"));
                    Response.Write(getLabs("Hematology"));
                    Response.Write(getLabs("Immunosuppression1"));
                    Response.Write(getLabs("PFT"));
                }
                else
                {
                    Response.Write(getLabs("Admin"));
                    Response.Write(getLabs("Immunosuppression"));
                    Response.Write(getLabs("Chemistry"));
                    Response.Write(getLabs("Hematology"));
                    Response.Write(getLabs("Immunosuppression1"));
                    Response.Write(getLabs("PFT"));
                    Response.Write(getLabs("Liver Function"));
                    Response.Write(getLabs("Lipids/Nutrition"));
                    Response.Write(getLabs("Antibiotics"));
                    Response.Write(getLabs("Blood Gas"));
                    Response.Write(getLabs("Iron Studies"));
                    Response.Write(getLabs("Coagulation"));
                    Response.Write(getLabs("Urinalysis"));
                    Response.Write(getLabs("Creat Clear"));
                    Response.Write(getLabs("Osteoporosis"));
                    Response.Write(getLabs("Thyroid"));
                    Response.Write(getLabs("Rheumatology"));
                    Response.Write(getLabs("Virology"));
                }
            }
            else if (app == "vca")
            {
                Response.Write(getLabs("Admin"));
                Response.Write(getLabs("Immunosuppression"));
                Response.Write(getLabs("Chemistry"));
                Response.Write(getLabs("Hematology"));
                Response.Write(getLabs("Immunosuppression1"));
                Response.Write(getLabs("Liver Function"));
                Response.Write(getLabs("Lipids/Nutrition"));
                Response.Write(getLabs("Antibiotics"));
                Response.Write(getLabs("Blood Gas"));
                Response.Write(getLabs("Iron Studies"));
                Response.Write(getLabs("Coagulation"));
                Response.Write(getLabs("Urinalysis"));
                Response.Write(getLabs("Creat Clear"));
                Response.Write(getLabs("Osteoporosis"));
                Response.Write(getLabs("Thyroid"));
                Response.Write(getLabs("Rheumatology"));
                Response.Write(getLabs("Virology"));
            }
            else
            {
                Response.Write(getLabs("Chemistry"));
                Response.Write(getLabs("Hematology"));
                Response.Write(getLabs("Coagulation"));
                Response.Write(getLabs("Liver Function"));
                if (app == "")
                {
                    if (txKidney || list == "kp") Response.Write(getLabs("Antibiotics"));
                    Response.Write(getLabs("24 Hour Urine"));
                    if (txKidney || list == "kp") Response.Write(getLabs("Urine Analysis"));
                }
                Response.Write(getLabs("Other Labs"));
                if (app == "") Response.Write(getLabs("Virology"));
                Response.Write(getLabs("Biopsy"));
                if (app == "")
                {
                    if ((LocalAppoint.Length > 0) && (txKidney || list == "kp")) Response.Write("<td colspan=2><font size=2 color=purple><b>First Return to Local Nephr. Date: " + LocalAppoint + "</b></font></td>");
                }
                Response.Write(getLabs("Immunosuppression"));
            }
            Response.Write("</table>\n");
            if ((bool)Session["FullAccess"])
            {
                Response.Write("<input type=submit value=Save> ");
                if (app == "" && user_job == "Nurse") Response.Write("<input type=submit name=btnSubmit value='Save & Add Communication'> ");
                Response.Write("<input type=reset value=Reset>");
            }
            Response.Write("</form>\n");

            
            if ((app == "") && ((txKidney) || (list == "kp")))
            {
                //add patient to call-back list only for KPL program
                Response.Write("<form action=callBackListUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + " method=post>");
                 
                if (user_job == "Nurse")
                {
                    sql = new SqlCommand("SELECT * FROM CallbackDue" +
                    " WHERE PatientID = " + patientId +
                    " AND isnull(nDone,0) = 0 ", conn_max);
                    rs = sql.ExecuteReader();

                    if (rs.Read()) Response.Write("<b><font color=purple>Added to call-back list on " + rs["nAddDt"] + "</font></b>");
                    else Response.Write("<input type=submit value='Add to Call-back List'>\n");

                    rs.Close();  
                }
                               
                Response.Write("</form>\n");

                //display and update Medication comment only for KPL program
                Response.Write("<form action=medCommentUpd.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&labs=" + labs + " method=post>" +
                    "<li><b>Plan: </b><input type=text name=txtImmunoComment size=70 style='font:8pt Arial' value='" + immunoComment + "'>");
                if (user_job == "Nurse" || user_job == "MD" || user_job == "Pharm" || user_job == "PCC")
                {
                    Response.Write("<input type=submit value=Update>\n");
                }

                if (immunoComment.Length > 0) Response.Write("<br><center><font size=-2><i>updated by: " + immunoCommentBy + " " + immunoCommentDate + " </font>");
                Response.Write("</form>\n");
            }
            sqlm = new SqlCommand("DROP TABLE " + labTable, conn_mindU);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("DROP TABLE " + labTable + "_dt", conn_mindH);
            sqlm.ExecuteNonQuery();
            conn_mindU.Close();
            conn_mindH.Close();
            
            // display other labs
            sql = new SqlCommand("SELECT * FROM LabValueOther" +
            " WHERE PatientID = " + patientId +
            " ORDER BY LabDate desc,Type", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                if (firstRec)
                {
                    Response.Write("<br><b>Other Lab Results</b><br>\n" +
                    "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
                    "<tr bgcolor=lightyellow><td align=center>Date</td><td align=center>Type</td><td align=center>Result</td><td align=center>Comments</td><td align=center>Entered By</td></tr>\n");
                    firstRec = false;
                }
                Response.Write("<tr><td align=center>" + function.trim12AM(rs["LabDate"].ToString()) + "</td>" +
                "<td align=center>" + rs["Type"] + "</td>" +
                "<td align=center>" + rs["Result"] + "</td>" +
                "<td>" + rs["Comments"] + "</td>" +
                "<td align=center>" + rs["EntryBy"] + "</td></tr>\n");
            }
            rs.Close();            
            Response.Write("</table></body></html>");
            conn_max.Close();
            conn_max1.Close();
        }
        
        // getLabs
        protected string getLabs(String labCat)
        {
            String htm,oddColor = "#E0FFFF",evnColor = "white",bgColor = oddColor,labType,collectDt;
            int rec;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlCommand sqlm,sqlm1;
            SqlDataReader rsm=null,rsm1=null;
            
            if (labCat == "Immunosuppression" && app != "lung" && app != "vca")
            {
                htm = "<tr><td><font size=2><b>Immunosuppression</td>";
                sqlm = new SqlCommand("SELECT * FROM " + labTable + "_dt", conn_mindH);
                rsm = sqlm.ExecuteReader();
                while (rsm.Read())
                {
                    htm = htm + "<td align=center nowrap>" + function.trim12AM(rsm["collect_dttm"].ToString()) + "<br>" + rsm["origin"] + "</td>";
                }
                rsm.Close();
                htm = htm + "</tr>\n";
            }
            else htm = "<tr><td colspan=" + cols + "><font size=2><b>" + labCat.Replace("Admin","").Replace("1","") + "</td></tr>\n";
            
            sql = new SqlCommand("SELECT LabType,mcode" +
            " FROM " + app + "LabCode" +
            " WHERE LabCat = '" + labCat + "'" +
            " AND LabType not in ('MELD Score','From/Entered By')" + immunoType +
            " ORDER BY LabCatSeq", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                labType = (String)rs["LabType"];
                htm = htm + "<tr bgcolor=" + bgColor + "><td align=center bgcolor=lightyellow>" + labType + "</td>";
                
                sqlm = new SqlCommand("SELECT * FROM " + labTable + "_dt", conn_mindH);
                rsm = sqlm.ExecuteReader();
                while (rsm.Read())
                {
                    collectDt = rsm["collect_dttm"].ToString();
                    if (labType.IndexOf(" dose") > -1)
                        htm = htm + getDose(labType,collectDt);
                    else if (labType.IndexOf(" goal") > -1)
                        if (list == "kp") htm = htm + getGoal(labType,collectDt,(String)rsm["origin"]);
                        else if (organ == "Liver") htm = htm + getLiverGoal(collectDt);
                        else htm = htm + getGoal(labType, collectDt, (String)rsm["origin"]);
                    else if (labType.IndexOf(" order") > -1)
                        htm = htm + getOrder(labType,collectDt,(String)rsm["origin"]);
                    else if ((app == "lung" || app == "vca") && labType.IndexOf(" comment") > -1)
                        htm = htm + getComment(labType,collectDt,(String)rsm["origin"]);
                    else if (rs["mcode"].ToString().Length == 0)
                        htm = htm + getOther(labType,collectDt,(String)rsm["origin"]);
                    else
                    {
                        htm = htm + "<td align=center>";
                        rec = 0;
                        sqlm1 = new SqlCommand("SELECT distinct result,result_txt,abn_flag,result_status FROM " + labTable +
                        " WHERE mcode in ('" + rs["mcode"].ToString().Replace(",", "','") + "')" +
                        " AND collect_dttm = '" + collectDt + "'", conn_mindU);
                        rsm1 = sqlm1.ExecuteReader();
                        while (rsm1.Read())
                        {
                            if (rec == 0)
                            {
                                if ((String)rsm1["result_status"] == "P") htm = htm + "<font color=red><b>Pending</b></font><br>";
                                if (rsm1["result"].ToString().Length > 0)
                                {
                                    htm = htm + rsm1["result"] + " <font color=red>" + rsm1["abn_flag"] + "</font>";
                                    ++rec;
                                }
                            }
                            if (rsm1["result_txt"].ToString().Length > 0)
                            {
                                if (rec > 0) htm = htm + "<br>";
                                htm = htm + rsm1["result_txt"];
                            }
                            ++rec;
                        }
                        rsm1.Close();
                        htm = htm + "&nbsp</td>";
                    }
                }
                rsm.Close();
                htm = htm + "</tr>\n";
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            return htm;
        }
        
        // getDose
        protected string getDose(String labType,String collectDt)
        {
            String htm = "", immuno = "", category = "", dosage,mySql;
            if (app != "heart") collectDt = function.trimTime(collectDt);
            
            if (labType == "Sirol dose") immuno = "Sirolimus";
            else if (labType == "Everol dose") immuno = "Everolimus";
            else if (labType == "CSA dose") immuno = "CSA,Neoral";
            else if (labType == "Tacro dose") immuno = "Tac,Prograf";
            else if (labType == "Tacro XR dose") immuno = "Tac XR";
            else if (labType == "CFZ dose") immuno = "CFZ";
            else if (labType == "Belatacept dose") immuno = "Belatacept";
            else if (labType == "Antimetabolite dose") category = "Antimetabolite";
            else if (labType == "Steroid dose") category = "Steroid";
            else if (labType == "Antibody dose") category = "Antibody";
            else if (labType == "HCV Meds dose") category = "HCVTreatment";
            else if (labType == "Cytokine Inhib dose") category = "Cytokine Inhibitor";
            else if (labType == "Diuretic dose") category = "Diuretic";
            else if (labType == "Neupogen dose") category = "Neupogen";
            else if (labType == "Antifungal dose") category = "Antifungal";
            else if (labType == "PCP Prophylaxis dose") category = "Prophylaxis";
            else if (labType == "Antiviral dose") category = "Antiviral";
            else if (labType == "Azithromycin dose") category = "Azithromycin";
            else if (labType == "Antibiotic dose") category = "Antibiotic";
            else if (labType == "Prednisone dose") category = "Prednisone";
            else if (labType == "Other dose") category = "Other";

            if (immuno.Length > 0)
            {
                mySql = "SELECT Dosage=isnull(Dose,'')+' '+isnull(Frequency,'')" +
                " FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND Immuno in ('" + immuno.Replace(",", "','") + "')";
            }
            else if (category != "Other")
            {
                mySql = "SELECT Dosage=isnull(Immuno,'')+': '+isnull(Dose,'')+' '+isnull(Frequency,'')" +
                " FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND Category = '" + category + "'";
            }
            else
            {
                mySql = "SELECT Dosage=isnull(Immuno,'')+': '+isnull(Dose,'')+' '+isnull(Frequency,'')" +
                " FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND (Category = 'Other' OR Immuno in ('Modified CSA','Sang Cy A'))";
            }
            SqlCommand sql2 = new SqlCommand(mySql +
            " AND StartDate < '" + collectDt + "'" +
            " AND (StopDate is null OR StopDate >= '" + function.trimTime(collectDt) + "')" +
            " ORDER BY StartDate desc", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.HasRows)
            {
                htm = htm + "<td align=center bgcolor=lightblue>";
                while (rs2.Read())
                {
                    dosage = (String)rs2["Dosage"];
                    if (dosage.IndexOf(":") == 0) dosage = dosage.Substring(2);
                    htm = htm + dosage + "<br>";
                }
            }
            else htm = htm + "<td>&nbsp;";
            htm = htm + "</td>";
            rs2.Close();
            return htm;
        }

        // getLiverGoal
        protected string getLiverGoal(String collectDt)
        {
            String htm = "", goal = "";

            SqlCommand sql2 = new SqlCommand("SELECT Med1,Med1Goal,Med2,Med2Goal,Med3,Med3Goal" + 
            " FROM ImmunoMaintPlan" +
            " WHERE PatientID = " + patientId +
            " AND StartMaintPlan <= '" + collectDt + "' ORDER BY StartMaintPlan desc", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                if (rs2["Med1Goal"].ToString().Length > 0 ) goal = rs2["Med1"] + ": " + rs2["Med1Goal"];
                if (rs2["Med2Goal"].ToString().Length > 0 ) goal = goal + ", " + rs2["Med2"] + ": " + rs2["Med2Goal"];
                if (rs2["Med3Goal"].ToString().Length > 0 ) goal = goal + ", " + rs2["Med3"] + ": " + rs2["Med3Goal"];
                htm = htm + "<td align=center bgcolor=#A9D0F5>" + goal + "<br><a href=" + max1Url + "vbs/immunoRoadmap/maintenancePlan.asp?ID=" + patientId + ">Change goal</a>&nbsp</td>";
            }
            else htm = htm + "<td align=center bgcolor=#A9D0F5><a href=" + max1Url + "vbs/immunoRoadmap/maintenancePlan.asp?ID=" + patientId + ">Add goal</a>&nbsp</td>";
            rs2.Close();
            return htm;
        }

        // getGoal
        protected string getGoal(String labType,String collectDt,String origin)
        {
            String htm = "", goal = "";

            if (labType == "Sirol goal") goal = "SirolGoal";
            else if (labType == "Everol goal") goal = "EverolGoal";
            else if (labType == "CSA goal") goal = "CSAGoal";
            else if (labType == "Tacro goal") goal = "TacroGoal";

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,Removed," + goal +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                    htm = htm + "<td align=center><font color=green>" + rs2[3] + "&nbsp</td>";
                else if (organ != "Liver" && (!noImmunoChange || (noImmunoChange && origin == "UWMC") || !ImmunoChangeOnlyGenNeph))
                    htm = htm + "<td align=center><input type=text style='font-size:8pt;color:green' name='txt" + goal + (int)rs2["ReviewID"] + "' value='" + rs2[3] + "' size=18 maxlength=50></td>";
                else htm = htm + "<td>&nbsp</td>";
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }

        // getOrder
        protected string getOrder(String labType,String collectDt,String origin)
        {
            String htm="",order="",chk=" checked",currentOrder="";
            int reviewId;
            
            if (labType == "Sirol order") order = "SirolOrder";
            else if (labType == "Everol order") order = "EverolOrder";
            else if (labType == "CSA order") order = "CSAOrder";
            else if (labType == "Tacro order") order = "TacroOrder";
            else if (labType == "Antimetabolite order") order = "MMFOrder";
            else if (labType == "Steroid order") order = "SteroidOrder";
            else if (labType == "Antibody order") order = "AntibodyOrder";
            else if (labType == "Cytokine Inhib order") order = "CytokineInhibitorOrder";
            else if (labType == "Diuretic order") order = "DiureticOrder";
            else if (labType == "Neupogen order") order = "NeupogenOrder";
            else if (labType == "Antifungal order") order = "AntifungalOrder";
            else if (labType == "PCP Prophylaxis order") order = "ProphylaxisOrder";
            else if (labType == "Antiviral order") order = "AntiviralOrder";
            else if (labType == "Azithromycin order") order = "AzithromycinOrder";
            else if (labType == "Antibiotic order") order = "AntibioticOrder";
            else if (labType == "Prednisone order") order = "PrednisoneOrder";
            else if (labType == "Other order") order = "OtherOrder";
            else if (labType == "Lab order")
            {
                if (organ == "Heart") order = "BMPFlag=isnull(BMPFlag,0),CBCFlag=isnull(CBCFlag,0),CMPFlag=isnull(CMPFlag,0),CSAFlag=isnull(CSAFlag,0),CylexFlag=isnull(CylexFlag,0),EVLFlag=isnull(EVLFlag,0),MPAFlag=isnull(MPAFlag,0),SirolFlag=isnull(SirolFlag,0),TacroFlag=isnull(TacroFlag,0)";
                else order = "TacroTf=isnull(TacroTf,''),CSATf=isnull(CSATf,''),SirolTf=isnull(SirolTf,''),BMPTf=isnull(BMPTf,''),CBDTf=isnull(CBDTf,''),LFTTf=isnull(LFTTf,''),CMVTf=isnull(CMVTf,''),OtherTf=isnull(OtherTf,''),OtherLabOrder=isnull(OtherLabOrder,'')";
            }
            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,Removed," + order +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                reviewId = (int)rs2["ReviewID"];
                if (labType == "Lab order")
                {
                    if (organ == "Heart")
                    {
                        htm = htm + "<td align=center>BMP<input type=checkbox name=BMPFlag" + reviewId;
                        if ((bool)rs2["BMPFlag"]) htm = htm + chk;
                        htm = htm + "><br>CBC<input type=checkbox name=CBCFlag" + reviewId;
                        if ((bool)rs2["CBCFlag"]) htm = htm + chk;
                        htm = htm + "><br>CMP<input type=checkbox name=CMPFlag" + reviewId;
                        if ((bool)rs2["CMPFlag"]) htm = htm + chk;
                        htm = htm + "><br>CSA<input type=checkbox name=CSAFlag" + reviewId;
                        if ((bool)rs2["CSAFlag"]) htm = htm + chk;
                        htm = htm + "><br>Cylex<input type=checkbox name=CylexFlag" + reviewId;
                        if ((bool)rs2["CylexFlag"]) htm = htm + chk;
                        htm = htm + "><br>EVL<input type=checkbox name=EVLFlag" + reviewId;
                        if ((bool)rs2["EVLFlag"]) htm = htm + chk;
                        htm = htm + "><br>MPA<input type=checkbox name=MPAFlag" + reviewId;
                        if ((bool)rs2["MPAFlag"]) htm = htm + chk;
                        htm = htm + "><br>Sirol<input type=checkbox name=SirolFlag" + reviewId;
                        if ((bool)rs2["SirolFlag"]) htm = htm + chk;
                        htm = htm + "><br>Tacro<input type=checkbox name=TacroFlag" + reviewId;
                        if ((bool)rs2["TacroFlag"]) htm = htm + chk;
                        htm = htm + ">";
                    }
                    else
                    {
                        htm = htm + "<td align=right nowrap>Tacro " + getLabOrderTf("TacroTf"+reviewId,(String)rs2["TacroTf"]) +
                        "CSA " + getLabOrderTf("CSATf"+reviewId,(String)rs2["CSATf"]) +
                        "Sirol " + getLabOrderTf("SirolTf"+reviewId,(String)rs2["SirolTf"]) +
                        "BMP " + getLabOrderTf("BMPTf"+reviewId,(String)rs2["BMPTf"]) +
                        "CBD " + getLabOrderTf("CBDTf"+reviewId,(String)rs2["CBDTf"]) +
                        "LFT " + getLabOrderTf("LFTTf"+reviewId,(String)rs2["LFTTf"]) +
                        "CMV PCR " + getLabOrderTf("CMVTf"+reviewId,(String)rs2["CMVTf"]) +
                        "<input type=text style='font:8pt Arial' name='OtherLabOrder" + reviewId + "' value='" + rs2["OtherLabOrder"] + "' size=4 maxlength=50>" +
                        getLabOrderTf("OtherTf"+reviewId,(String)rs2["OtherTf"]);
                    }
                }
                else if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                {
                    if (rs2[3].ToString().Length > 0)
                    {
                        htm = htm + "<td align=center><div style='background-color:yellow'>" + rs2[3];
                        currentOrder = (String)rs2[3];
                    }
                    else htm = htm + "<td>&nbsp;";
                }
                else if ((user_job == "MD" || user_pfx == "MD" || user_pfx == "ARNP") && (organ == "Liver" ))
                    htm = htm + "<td align=center><input type=text style='font:8pt Arial' name='txt" + order + reviewId + "' value='" + rs2[3] + "' size=18 maxlength=500>";
                else if ((user_job == "MD" || user_pfx == "MD" || user_pfx == "ARNP") && (!noImmunoChange) && (!ImmunoChangeOnlyGenNeph))
                    htm = htm + "<td align=center><input type=text style='font:8pt Arial' name='txt" + order + reviewId + "' value='" + rs2[3] + "' size=18 maxlength=500>";
                else htm = htm + "<td align=center>" + rs2[3] + "&nbsp";
            }
            else htm = htm + "<td>&nbsp";
            rs2.Close();
            if (organ == "Lung" || organ == "VCA")
            {
                sql2 = new SqlCommand("SELECT ReviewDate," + order +
                " FROM ImmunoReviewHist" +
                " WHERE PatientID = " + patientId +
                " AND LabDate = '" + collectDt + "'" +
                " ORDER BY ReviewDate desc", conn_max1);
                rs2 = sql2.ExecuteReader();
                while (rs2.Read())
                {
                    if (labType == "Lab order")
                    {
                        if ((String)rs2["TacroTf"] != "" || (String)rs2["CSATf"] != "" || (String)rs2["SirolTf"] != "" || (String)rs2["BMPTf"] != "" || (String)rs2["CBDTf"] != "" || (String)rs2["LFTTf"] != "" || (String)rs2["CMVTf"] != "" || (String)rs2["OtherTf"] != "") htm = htm + "<hr noshade size=1><i>" + rs2["ReviewDate"] + "</i>";
                        if ((String)rs2["TacroTf"] != "") htm = htm + "<br>Tacro: " + rs2["TacroTf"];
                        if ((String)rs2["CSATf"] != "") htm = htm + "<br>CSA: " + rs2["CSATf"];
                        if ((String)rs2["SirolTf"] != "") htm = htm + "<br>Sirol: " + rs2["SirolTf"];
                        if ((String)rs2["BMPTf"] != "") htm = htm + "<br>BMP: " + rs2["BMPTf"];
                        if ((String)rs2["CBDTf"] != "") htm = htm + "<br>CBD: " + rs2["CBDTf"];
                        if ((String)rs2["LFTTf"] != "") htm = htm + "<br>LFT: " + rs2["LFTTf"];
                        if ((String)rs2["CMVTf"] != "") htm = htm + "<br>CMV PCR: " + rs2["CMVTf"];
                        if ((String)rs2["OtherTf"] != "") htm = htm + rs2["OtherLabOrder"] + ": " + rs2["OtherTf"];
                    }
                    else if (rs2[1].ToString().Length > 0 && rs2[1].ToString() != currentOrder) htm = htm + "</div><hr noshade size=1><i>" + rs2["ReviewDate"] + "</i><br>" + rs2[1];
                }
                rs2.Close();
            }
            htm = htm + "</td>";
            return htm;
        }

        // getLabOrderTf
        protected string getLabOrderTf(String tfName,String tf)
        {
            String htm = "<select name=" + tfName + " style='font:8pt Arial'><option><option value='1-2 days'";
            if (tf == "1-2 days") htm = htm + " selected";
            htm = htm + ">1-2 days<option value='3-5 days'";
            if (tf == "3-5 days") htm = htm + " selected";
            htm = htm + ">3-5 days<option value='6-10 days'";
            if (tf == "6-10 days") htm = htm + " selected";
            htm = htm + ">6-10 days<option value='11-20 days'";
            if (tf == "11-20 days") htm = htm + " selected";
            htm = htm + ">11-20 days<option value='1-2 months'";
            if (tf == "1-2 months") htm = htm + " selected";
            htm = htm + ">1-2 months<option value='2-3 months'";
            if (tf == "2-3 months") htm = htm + " selected";
            htm = htm + ">2-3 months</select><br>";
            return htm;
        }
        
        // getComment
        protected string getComment(String labType,String collectDt,String origin)
        {
            String htm = "", comment = "";

            if (labType == "Tacro comment") comment = "TacroComment";
            else if (labType == "CSA comment") comment = "CSAComment";
            else if (labType == "Sirol comment") comment = "SirolComment";
            else if (labType == "Antimetabolite comment") comment = "AntimetaboliteComment";
            else if (labType == "Neupogen comment") comment = "NeupogenComment";
            else if (labType == "Steroid comment") comment = "SteroidComment";
            else if (labType == "Antifungal comment") comment = "AntifungalComment";
            else if (labType == "PCP Prophylaxis comment") comment = "ProphylaxisComment";
            else if (labType == "Antibody comment") comment = "AntibodyComment";
            else if (labType == "Cytokine Inhib comment") comment = "CytokineInhibitorComment";
            else if (labType == "Antiviral comment") comment = "AntiviralComment";
            else if (labType == "Azithromycin comment") comment = "AzithromycinComment";
            else if (labType == "Antibiotic comment") comment = "AntibioticComment";
            else if (labType == "Other comment") comment = "OtherComment";

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,RemovedLung=isnull(RemovedLung,0),Removed=isnull(Removed,0)," + comment +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedLung"] || (bool)rs2["Removed"]) htm = htm + "<td align=center>" + rs2[4].ToString() + "&nbsp</td>";
                else htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=2 cols=20 name='txt" + comment + rs2["ReviewID"] + "'>" + rs2[4].ToString() + "</textarea></td>";
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }
        
        // getOther
        protected string getOther(String labType,String collectDt,String origin)
        {
            String LocalMDName = "",  PtStatus = "", noChange, htm = "", chk = " checked", nSource = "";

            SqlCommand sql = new SqlCommand("SELECT LName" +
                        " FROM max_adm.qLocalImmunoMD" +
                        " WHERE PatientID = " + patientId +" " , conn_max1);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read()) LocalMDName = rs[0].ToString();
            rs.Close();

            SqlCommand sql1 = new SqlCommand("SELECT PatientStatus,ReturnLocalNeph" +
                        " FROM PatientDemographic" +
                        " WHERE PatientID = " + patientId + " ", conn_max1);
            SqlDataReader rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                PtStatus = rs1[0].ToString();
                
            }
            rs1.Close();

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,ReviewDate,DatePtNotified,PtNotifiedBy,Addendum,AddendumBy,RNNote,RNNoteAuthenticated,Comments,OtherComment," +
            "NoChange,Agree,MDAgree,Removed=isnull(Removed,0),RemovedLiver=isnull(RemovedLiver,0),RemovedKP=isnull(RemovedKP,0),RemovedLung=isnull(RemovedLung,0),RemovedHeart=isnull(RemovedHeart,0),RemovedVCA=isnull(RemovedVCA,0)," +
            "nLabDt,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nBMP=isnull(nBMP,0),nCBD=isnull(nCBD,0),nLFT=isnull(nLFT,0),nCMV=isnull(nCMV,0),nEBV=isnull(nEBV,0),nPOSA=isnull(nPOSA,0),nVORI=isnull(nVORI,0),nOther,nSource,LabsSeen" +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                noChange = rs2["NoChange"].ToString();
                if (labType == "Comments")
                {
                    if (app == "" || app == "vca")
                    {
                        if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>" + rs2["Comments"] + "<br>" + rs2["OtherComment"] + "&nbsp</td>";
                        else if ((organ == "Liver") || (((organ != "Liver" && !noImmunoChange) || (organ != "Liver" && noImmunoChange && origin == "UWMC")) && (organ != "Liver" && !ImmunoChangeOnlyGenNeph)))
                            htm = htm + "<td align=center>" + rs2["Comments"] + "<br><textarea style='font:8pt Arial' rows=5 cols=20 maxlength=1000 name='txtOtherComment" + rs2["ReviewID"] + "'>" + rs2["OtherComment"] + "</textarea></td>";
                        else htm = htm + "<td>" + rs2["Comments"] + "<br>" + rs2["OtherComment"] + "&nbsp</td>";
                    }
                    else
                    {
                        if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>" + rs2["Comments"] + "&nbsp</td>";
                        else if ((organ == "Liver") || (((organ != "Liver" && !noImmunoChange) || (organ != "Liver" && noImmunoChange && origin == "UWMC")) && (organ != "Liver" && !ImmunoChangeOnlyGenNeph)))
                            htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=5 cols=20 maxlength=1000 name='txtComments" + rs2["ReviewID"] + "'>" + rs2["Comments"] + "</textarea></td>";
                        else htm = htm + "<td>" + rs2["Comments"] + "&nbsp</td>";
                    }
                    
                }
                else if (labType == "UW/HMC Nephrologist")
                {
                    htm = htm + "<td align=center>" + LocalMDName + "</td>";
                }
                
                else if (labType == "MD Check")
                {
                    if (list == "liver")
                    {
                        if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                        {
                            if (noChange == "True") htm = htm + "<td align=center>No Change</td>";
                            else if (noChange == "False") htm = htm + "<td align=center>Changes</td>";
                            else htm = htm + "<td>&nbsp</td>";
                        }
                        else
                        {
                            if (user_job == "MD" || user_pfx == "MD" || user_pfx == "ARNP")
                            {
                                if (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1) htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                               "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes" +
                               "<br><font color=red>needs nephrologist/hepatologist review</td>";
                                else if (immunoMD.IndexOf("Nephrologist/Liver Surgeon") > -1) htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                                 "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes" +
                                 "<br><font color=red>needs nephrologist/liver surgeon review</td>";
                                else if (immunoMD.IndexOf("Nephrologist") > -1) htm = htm + "<td align=center><font color=red>nephrologist review only</td>";
                                else htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                                "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes</td>";
                            }
                            else
                            {
                                if (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1) htm = htm + "<td align=center><font color=red>needs nephrologist/hepatologist review</td>";
                                else if (immunoMD.IndexOf("Nephrologist/Liver Surgeon") > -1) htm = htm + "<td align=center><font color=red>needs nephrologist/liver surgeon review</td>";
                                else if (immunoMD.IndexOf("Nephrologist") > -1) htm = htm + "<td align=center><font color=red>nephrologist review only</td>";
                                else htm = htm + "<td align=center>&nbsp</td>";
                            }

                        }
                    }
                    else
                    {
                        if (user_job == "MD" || user_pfx == "MD" || user_pfx == "ARNP")
                        {

                            if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                            {
                                if ((rs2["MDReview"].ToString() == "Rasha Alawieh, MD") || (rs2["Agree"].ToString() == "True"))
                                {
                                    if (noChange == "True")
                                    {
                                        htm = htm + "<td align=center>No Change<br><input type=checkbox name='txtAgree" + rs2["ReviewID"] + "' value=1 ";
                                        if (rs2["Agree"].ToString() == "True") htm = htm + "checked disabled readonly><font color=green";
                                        htm = htm + ">Agree<br>" + rs2["MDAgree"] + "</td>";
                                    }
                                    else if (noChange == "False")
                                    {
                                        htm = htm + "<td align=center>Changes<br><input type=checkbox name='txtAgree" + rs2["ReviewID"] + "' value=1 ";
                                        if (rs2["Agree"].ToString() == "True") htm = htm + "checked disabled readonly><font color=green";
                                        htm = htm + ">Agree<br>" + rs2["MDAgree"] + "</font></td>";
                                    }
                                    else htm = htm + "<td>&nbsp</td>";
                                }
                                else
                                {
                                    if (noChange == "True") htm = htm + "<td align=center>No Change</td>";
                                    else if (noChange == "False") htm = htm + "<td align=center>Changes</td>";
                                    else htm = htm + "<td>&nbsp</td>";
                                }
                            }
                            else if (origin == "HMC")
                            {
                                if (!noImmunoChange && !ImmunoChangeOnlyGenNeph)
                                {
                                    htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                                    "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes" +
                                    "<br><font color=red>needs HMC records review</td>";
                                }
                                else if (noImmunoChange) 
                                {
                                    htm = htm + "<td align=center><font color=red>needs HMC records review<br>local nephrologist following patient</font><br>" +
                                    "Suggestion: <input type=text style='font:8pt Arial' name='txtSuggestions" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\" size=18></td>";
                                }
                                else if (ImmunoChangeOnlyGenNeph)
                                {
                                    htm = htm + "<td align=center><font color=red>needs HMC records review<br>UW general nephrologist following patient</font><br>" +
                                    "Suggestion: <input type=text style='font:8pt Arial' name='txtSuggestions" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\" size=18></td>";
                                }
                            }
                            else if ((!noImmunoChange || (noImmunoChange && origin != "External")) && !ImmunoChangeOnlyGenNeph)
                            {
                                htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                                 "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes";
                                if ((immunoMD.IndexOf("Nephrologist") > -1) || (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1)) htm = htm + "<br><font color=red>needs nephrologist/hepatologist review</td>";
                            }
                            else if (ImmunoChangeOnlyGenNeph)
                            {
                                htm = htm + "<td align=center><font color=red>UW general nephrologist following patient</font><br>" +
                                "Suggestion: <input type=text style='font:8pt Arial' name='txtSuggestions" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\" size=18></td>";
                            }
                            else
                            {
                                htm = htm + "<td align=center><font color=red>local nephrologist following patient</font><br>" +
                                "Suggestion: <input type=text style='font:8pt Arial' name='txtSuggestions" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\" size=18></td>";
                            }
                        }
                        else
                        {
                            if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                            {
                                if ((rs2["MDReview"].ToString() == "Rasha Alawieh, MD") || (rs2["Agree"].ToString() == "True"))
                                {
                                    if (noChange == "True")
                                    {
                                        htm = htm + "<td align=center>No Change<br><input type=checkbox disabled readonly ";
                                        if (rs2["Agree"].ToString() == "True") htm = htm + "checked><font color=green";
                                        htm = htm + ">Agree<br>" + rs2["MDAgree"] + "</font></td>";
                                    }
                                    else if (noChange == "False")
                                    {
                                        htm = htm + "<td align=center>Changes<br><input type=checkbox disabled readonly ";
                                        if (rs2["Agree"].ToString() == "True") htm = htm + "checked><font color=green";
                                        htm = htm + ">Agree<br>" + rs2["MDAgree"] + "</font></td>";
                                    }
                                    else htm = htm + "<td>&nbsp</td>";
                                }
                                else
                                {
                                    if (noChange == "True") htm = htm + "<td align=center>No Change</td>";
                                    else if (noChange == "False") htm = htm + "<td align=center>Changes</td>";
                                    else htm = htm + "<td>&nbsp</td>";
                                }
                            }
                            else if (origin == "HMC")
                            {
                                if (!noImmunoChange && !ImmunoChangeOnlyGenNeph) htm = htm + "<td align=center><font color=red>needs HMC records review</td>";
                                else if (noImmunoChange) htm = htm + "<td align=center><font color=red>needs HMC records review<br>local nephrologist following patient</font><br>Suggestion: " + rs2["Comments"] + "</td>";
                                else if (ImmunoChangeOnlyGenNeph) htm = htm + "<td align=center><font color=red>needs HMC records review<br>UW general nephrologist following patient</font><br>Suggestion: " + rs2["Comments"] + "</td>";
                            }
                            else if ((!noImmunoChange || (noImmunoChange && origin != "External")) && !ImmunoChangeOnlyGenNeph)
                            {
                                htm = htm + "<td align=center>&nbsp";
                                if ((immunoMD.IndexOf("Nephrologist") > -1) || (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1)) htm = htm + "<br><font color=red>needs nephrologist/hepatologist review</td>";
                            }
                            else if (ImmunoChangeOnlyGenNeph)
                            {
                                htm = htm + "<td align=center><font color=red>UW general nephrologist following patient</font><br>" +
                                "Suggestion: " + rs2["Comments"] + "</td>";
                            }

                            else
                            {
                                htm = htm + "<td align=center><font color=red>local nephrologist following patient</font><br>" +
                                "Suggestion: " + rs2["Comments"] + "</td>";
                            }
                        }
                    }
                }

                else if (labType == "Labs at time of Date Stamp")
                {
                    htm = htm + "<td align=center>" + rs2["LabsSeen"] + "</td>";
                }
                else if (labType == "Date Stamp")
                {
                    htm = htm + "<td align=center>" + rs2["MDReview"] + "<br>" + rs2["ReviewDate"] + "</td>";
                }
                else if (labType == "Patient Notified")
                {
                    if (organ == "Lung" && rs2["DatePtNotified"].ToString().Length > 0 && (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedLung"] || (bool)rs2["Removed"])) htm = htm + "<td align=center>" + rs2["DatePtNotified"] + "</td>";
                    else if (organ == "VCA" && rs2["DatePtNotified"].ToString().Length > 0 && (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedVCA"] || (bool)rs2["Removed"])) htm = htm + "<td align=center>" + rs2["DatePtNotified"] + "</td>";
                    else if (organ != "Lung" && organ != "VCA" && rs2["DatePtNotified"].ToString().Length > 0) htm = htm + "<td align=center>" + rs2["DatePtNotified"] + "</td>";
                    else if (user_job == "MD" && (bool)rs2["RemovedKP"]) htm = htm + "<td align=center>" + rs2["DatePtNotified"] + "</td>";
                    else htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtDatePtNotified" + rs2["ReviewID"] + "'>" + rs2["DatePtNotified"].ToString() + "</textarea></td>";
                }
                else if (labType == "Pt Notified Stamp")
                {
                    htm = htm + "<td>" + rs2["PtNotifiedBy"] + "</td>";
                }
                else if (labType == "Next Lab")
                {
                    htm = htm + "<td nowrap>Next Lab Date <input type=text name='nLabDt" + rs2["ReviewID"] + "' value='" + function.trim12AM(rs2["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"><br>" +
                    "TAC<input type=checkbox name=nTAC" + rs2["ReviewID"];
                    if ((bool)rs2["nTAC"]) htm = htm + chk;
                    htm = htm + ">CSA<input type=checkbox name=nCSA" + rs2["ReviewID"];
                    if ((bool)rs2["nCSA"]) htm = htm + chk;
                    htm = htm + ">SIRO<input type=checkbox name=nSIRO" + rs2["ReviewID"];
                    if ((bool)rs2["nSIRO"]) htm = htm + chk;
                    htm = htm + "><br>BMP<input type=checkbox name=nBMP" + rs2["ReviewID"];
                    if ((bool)rs2["nBMP"]) htm = htm + chk;
                    htm = htm + ">CBD<input type=checkbox name=nCBD" + rs2["ReviewID"];
                    if ((bool)rs2["nCBD"]) htm = htm + chk;
                    htm = htm + ">LFT<input type=checkbox name=nLFT" + rs2["ReviewID"];
                    if ((bool)rs2["nLFT"]) htm = htm + chk;
                    htm = htm + "><br>CMV<input type=checkbox name=nCMV" + rs2["ReviewID"];
                    if ((bool)rs2["nCMV"]) htm = htm + chk;
                    htm = htm + ">EBV<input type=checkbox name=nEBV" + rs2["ReviewID"];
                    if ((bool)rs2["nEBV"]) htm = htm + chk;
                    htm = htm + ">POSA<input type=checkbox name=nPOSA" + rs2["ReviewID"];
                    if ((bool)rs2["nPOSA"]) htm = htm + chk;
                    htm = htm + "><br>VORI<input type=checkbox name=nVORI" + rs2["ReviewID"];
                    if ((bool)rs2["nVORI"]) htm = htm + chk;
                    htm = htm + ">Other <input type=text style='font:8pt Arial' name=nOther" + rs2["ReviewID"] + " value='" + rs2["nOther"] + "' size=7 maxlength=50><br>"+
                    "Source <select name=nSource" + rs2["ReviewID"] + " style='font:8pt Arial'><option value=E><option value=E";
                    nSource = rs2["nSource"].ToString();
                    if (nSource == "E") htm = htm + " selected";
                    htm = htm + ">External</OPTION><OPTION VALUE=EE";
                    if (nSource == "EE") htm = htm + " selected";
                    htm = htm + ">External (EPIC)</OPTION><OPTION VALUE=EI";
                    if (nSource == "EI") htm = htm + " selected";
                    htm = htm + ">External (Interpath)</OPTION><OPTION VALUE=EL";
                    if (nSource == "EL") htm = htm + " selected";
                    htm = htm + ">External (LabCorp)</OPTION><OPTION VALUE=EQ";
                    if (nSource == "EQ") htm = htm + " selected";           
                    htm = htm + ">External (Quest)</OPTION><OPTION VALUE=I";
                    if (nSource == "I") htm = htm + " selected";
                    htm = htm + ">Internal</select></td>";
                }
                else if (labType == "Addendum")
                {
                    if (organ == "Liver")
                    {
                        if ((bool)rs2["RemovedLiver"] || (bool)rs2["Removed"] || rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }
                    else if (organ == "Lung")
                    {
                        if (rs2["Addendum"].ToString().Length > 0 && (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedLung"] || (bool)rs2["Removed"])) htm = htm + "<td align=center>" + rs2["Addendum"];
                        else htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtAddendum" + rs2["ReviewID"] + "'>" + rs2["Addendum"] + "</textarea>";
                        if (user_job == "Nurse") htm = htm + "<br><input type=submit style=width:85px name='btnSubmit" + rs2["ReviewID"] + "' value='Alert MD'>";
                        htm = htm + "</td>";
                    }
                    else if (organ == "VCA")
                    {
                        if (rs2["Addendum"].ToString().Length > 0 && (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedVCA"] || (bool)rs2["Removed"])) htm = htm + "<td align=center>" + rs2["Addendum"];
                        else htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtAddendum" + rs2["ReviewID"] + "'>" + rs2["Addendum"] + "</textarea>";
                        if (user_job == "Nurse") htm = htm + "<br><input type=submit style=width:85px name='btnSubmit" + rs2["ReviewID"] + "' value='Alert MD'>";
                        htm = htm + "</td>";
                    }
                    else if (organ == "Heart")
                    {
                        if ((bool)rs2["RemovedHeart"] || (bool)rs2["Removed"] || rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }
                    else
                    {
                        if (rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else if (user_job == "MD" && list == "liver")
                            htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                        else if (user_job == "MD" && (bool)rs2["RemovedKP"])
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }

                }
                else if (labType == "Addendum Stamp")
                {
                    htm = htm + "<td>" + rs2["AddendumBy"] + "</td>";
                }
                else if (labType == "RN Note Authentication")
                {
                    if (rs2["RNNoteAuthenticated"].ToString().Length > 0)
                    {
                        htm = htm + "<td align=center>" + rs2["RNNote"] + " by " + rs2["RNNoteAuthenticated"] + "<input type=hidden name='txtRNNote" + rs2["ReviewID"] + "' value=\"" + rs2["RNNote"] + "\">";
                        if (user_job == "Nurse" )
                        {
                            if (organ == "Liver" && (PtStatus.IndexOf("Post Kidney") == -1) && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (app != "" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/" + app + "/reports/letterImmuno.asp?chg=1&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (app != "")
                                htm = htm + "<br><a href=" + max1Url + "vbs/" + app + "/reports/letterImmuno.asp?chg=0&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (noChange == "True" && (PtStatus.IndexOf("Liver") == -1))
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                        }
                    }
                    else if (app == "" && user_job == "MD" && (bool)rs2["RemovedKP"])
                        htm = htm + "<td align=center>" + rs2["RNNote"] + " by " + rs2["RNNoteAuthenticated"] + "<input type=hidden name='txtRNNote" + rs2["ReviewID"] + "' value=\"" + rs2["RNNote"] + "\">";
                    else
                    {
                        htm = htm + "<td align=center><textarea style='font:8pt Arial' rows=3 cols=20 name='txtRNNote" + rs2["ReviewID"] + "'>" + rs2["RNNote"] + "</textarea>";
                        if (user_job == "Nurse" )
                        {
                            htm = htm + "<br><input type=submit style=width:85px name='btnSubmit" + rs2["ReviewID"] + "' value='Send Order'>";
                            if (organ == "Liver" && (PtStatus.IndexOf("Post Kidney") == -1) && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Liver" && (PtStatus.IndexOf("Post Kidney") == -1) && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (app != "" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/" + app + "/reports/letterImmuno.asp?chg=0&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (app != "" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/" + app + "/reports/letterImmuno.asp?chg=1&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (noChange == "True" && (PtStatus.IndexOf("Liver") == -1))
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (noChange == "False" && (PtStatus.IndexOf("Liver") == -1))
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                        }
                    }
                    if ((organ == "Lung" || organ == "VCA") && user_job == "Nurse" && noChange.Length > 0) htm = htm + "<br><input type=submit style=width:85px name='btnSubmit" + rs2["ReviewID"] + "' value='New Order'>";
                    htm = htm + "</td>";
                }
                else if (labType == "Remove" && user_job == "Nurse")
                {
                    
                    if (organ == "Lung")
                    {
                        if ((bool)rs2["RemovedLung"] || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>V<input type=hidden name=txtRemovedLung" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedLung"]) + "></td>";
                        else
                            htm = htm + "<td align=center><input type=checkbox name=txtRemovedLung" + rs2["ReviewID"] + " value=1></td>";
                    }
                    else if (organ == "Heart")
                    {
                        if ((bool)rs2["RemovedHeart"] || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>V<input type=hidden name=txtRemovedHeart" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedHeart"]) + "></td>";
                        else
                            htm = htm + "<td align=center><input type=checkbox name=txtRemovedHeart" + rs2["ReviewID"] + " value=1></td>";
                    }
                    else if (organ == "VCA")
                    {
                        if ((bool)rs2["RemovedVCA"] || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>V<input type=hidden name=txtRemovedVCA" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedVCA"]) + "></td>";
                        else
                            htm = htm + "<td align=center><input type=checkbox name=txtRemovedVCA" + rs2["ReviewID"] + " value=1></td>";
                    }
                    else
                        
                    {
                        if (list == "liver")
                        {
                            if ((bool)rs2["RemovedLiver"] || (bool)rs2["Removed"])
                                htm = htm + "<td align=center>V<input type=hidden name=txtRemovedLiver" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedLiver"]) + "></td>";
                            else
                            {
                                if (user_id == "myeager")
                                 htm = htm + "<td align=center>&nbsp</td>";
                               else
                                 htm = htm + "<td align=center><input type=checkbox name=txtRemovedLiver" + rs2["ReviewID"] + " value=1></td>";
                            }
                        }
                        else if (list == "kp")
                        {
                            if ((bool)rs2["RemovedKP"] || (bool)rs2["Removed"])
                                htm = htm + "<td align=center>V<input type=hidden name=txtRemovedKP" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedKP"]) + "></td>";
                            else
                                htm = htm + "<td align=center><input type=checkbox name=txtRemovedKP" + rs2["ReviewID"] + " value=1></td>";
                        }
                        else
                            htm = htm + "<td>&nbsp</td>";

                    }

                }
                else if (labType == "Remove" && user_job != "Nurse" && app == "" && list != "Liver")
                {
                    if ((bool)rs2["RemovedKP"] || (bool)rs2["Removed"])
                        htm = htm + "<td align=center>from RN list<input type=hidden name=txtRemovedKP" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedKP"]) + "></td>";
                    else
                        htm = htm + "<td>&nbsp</td>";
                }
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }
        
        // toBool
        protected bool toBool(String val)
        {
            val = val.Trim();
            if (val.Length == 0 || val == "False" || val == "0") return false;
            else return true;
        }        
    }
}