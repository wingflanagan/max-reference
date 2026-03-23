using System;
using System.Data.SqlClient;
using System.Diagnostics;
using System.IO;
using System.Text;
using System.Net.Mail;
using System.Web;
using System.Xml;

namespace TxEpic.max
{
    public class function
    {
        // Method:      LogAccess
        //
        // Parameters:  user_id, app, page, patientId, MRN, conn_maxStr
        //
        // Description: log screen access
        //
        public static void LogAccess(String user_id, String app, String page, String patientId, String MRN, String conn_maxStr)
        {
            if (patientId == null || MRN == null) patientId = "null";
            if (page.IndexOf(".") > -1) page = page.Substring(0, page.IndexOf("."));

            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlCommand sql = new SqlCommand("INSERT INTO AccessLog VALUES ('" + user_id + "','" + app + "','" + page.Replace("vbs/", "") + "','" + DateTime.Now + "'," + patientId + ",'" + MRN + "')", conn_max);
            sql.ExecuteNonQuery();
            conn_max.Close();
        }

        // Method:      GetPatName
        //
        // Parameters:  ID, conn_maxStr
        //
        // Description: get patient name
        //
        public static string GetPatName(String ID, String conn_maxStr)
        {
            String patName = "";
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlCommand sql = new SqlCommand("SELECT LastName+', '+FirstName+' '+isnull(MiddleName,'') FROM PatientDemographic WHERE PatientID = " + ID, conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read()) patName = (String)rs[0];
            rs.Close();
            conn_max.Close();
            return patName;
        }

        // Method:      GetPatUnit
        //
        // Parameters:  MRN, conn_mindStr
        //
        // Description: get inpatient unit
        //
        public static string GetPatUnit(String MRN, String conn_mindStr)
        {
            String unitCd = "";
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = conn_mindStr;
            conn_mindU.Open();
            SqlCommand sqlm = new SqlCommand("SELECT t.unit_cd,sv.hosp_id" +
            " FROM sv_ip s,transfer t left join service sv on t.svc_cd = sv.svc_cd" +
            " WHERE s.pat_no = '" + MRN + "'" +
            " AND s.pat_no = t.pat_no" +
            " AND s.sv_seq = t.sv_seq" +
            " AND isnull(s.disch_dt,'') = ''" +
            " AND isnull(t.eff_thru_dttm,'') = ''" +
            " AND t.last_trans = 'y'", conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
               if (rsm[1].ToString() == "U") unitCd = "UWMC " + rsm[0].ToString();
               else if (rsm[1].ToString() == "W") unitCd = "NWH " + rsm[0].ToString();
               else if (rsm[1].ToString() == "H") unitCd = "HMC " + rsm[0].ToString();
               else unitCd = rsm[0].ToString();
            }
            rsm.Close();
            conn_mindU.Close();
            return unitCd;
        }

        // Method:      GetPostTxOrgan
        //
        // Parameters:  ID, app, conn_max
        //
        // Description: get post transplant organ
        //
        public static string GetPostTxOrgan(String ID, String app, SqlConnection conn_max)
        {
            String organ = "";            
            SqlCommand sql = new SqlCommand("SELECT w.Organ" +
            " FROM PatientDemographic d,Workup" + app + " w" +
            " WHERE d.PatientID = " + ID +
            " AND d.PatientType <> 'Donor'" +
            " AND d.PatientID = w.PatientID" +
            " AND w.Status not in ('Inactive','Died','Activated')" +
            " AND (w.Status in ('Transplanted','Graft Failure') OR d.PatientStatus like '%Post%' OR d.PatientStatus like '%Failed%')" +
            " ORDER BY w.ReferralDate desc", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read()) organ = (String)rs[0];
            rs.Close();
            return organ;
        }

        // Method:      GetPatHdr
        //
        // Parameters:  ID, conn_maxStr
        //
        // Description: get patient header
        //
        public static string GetPatHdr(String ID, String conn_maxStr)
        {
            String patHdr = "";
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlCommand sql = new SqlCommand("SELECT * FROM PatientDemographic WHERE PatientID = " + ID, conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
            	patHdr = "<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>\n" +
            	"<tr><td><b>" + (String)rs["LastName"] + ", " + (String)rs["FirstName"] + " " + rs["MiddleName"].ToString() + "&nbsp;&nbsp;U" + rs["HospitalNum"].ToString().Replace("-","") + "</td>" +
            	"<td><b>" + (String)rs["PatientType"] + "</td>" +
            	"<td><b>DOB " + function.trim12AM(rs["DOB"].ToString()) + "</td>" +
            	"<td align=right><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            	"<tr><td colspan=4><hr noshade size=1></td></tr></table>\n";
            }
            rs.Close();
            conn_max.Close();
            return patHdr;
        }

        // Method:      GetPatTxHdr
        //
        // Parameters:  ID, Referral, app, conn_maxStr
        //
        // Description: get patient tx header
        //
        public static string GetPatTxHdr(String ID, String Referral, String app, String conn_maxStr)
        {
            String mySql,patHdr = "";
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            mySql = "SELECT d.*,t.TxDate" +
            " FROM PatientDemographic d LEFT JOIN " + app + "Transplants t ON d.PatientID = t.PatientID";
            if (Referral.Length > 0) mySql = mySql + " AND t.ReferralID = " + Referral;
            mySql = mySql + " WHERE d.PatientID = " + ID + " ORDER BY t.TxDate desc";
            SqlCommand sql = new SqlCommand(mySql, conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
            	patHdr = "<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>\n" +
            	"<tr><td><b>" + (String)rs["LastName"] + ", " + (String)rs["FirstName"] + " " + rs["MiddleName"].ToString() + "&nbsp;&nbsp;U" + rs["HospitalNum"].ToString().Replace("-","") + "</td><td>";
            	if (rs["TxDate"].ToString().Length > 0) patHdr = patHdr + "<b>Tx " + function.trim12AM(rs["TxDate"].ToString());
            	patHdr = patHdr + "</td><td><b>DOB " + function.trim12AM(rs["DOB"].ToString()) + "</td>" +
            	"<td align=right><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            	"<tr><td colspan=4><hr noshade size=1></td></tr></table>\n";
            }
            rs.Close();
            conn_max.Close();
            return patHdr;
        }
        
        // Method:      GetLab
        //
        // Parameters:  MRN, ID, mcode, labnum, conn_mindU, conn_mindH, conn_max
        //
        // Description: get lab result
        //
        public static string GetLab(String MRN, String ID, String mcode, String labnum, SqlConnection conn_mindU, SqlConnection conn_mindH, SqlConnection conn_max)
        {
            String mySql,resultu="",resulth="",resulte="",result="";
            DateTime labuDt=Convert.ToDateTime("1/1/1900"),labhDt=labuDt,labeDt=labuDt;
            
            mySql = "SELECT b.collect_dttm,result=convert(varchar,r.result)" +
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,mcode m" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = b.pat_no" +
            " AND b.result_status = 'F'" +
            " AND b.pat_no = r.pat_no" +
            " AND r.result is not null" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode in ('" + mcode.Replace(",","','") + "')" +
            " UNION SELECT b.collect_dttm,result=t.lab_result_txt" +
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,lab_result_txt t,mcode m" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = b.pat_no" +
            " AND b.result_status = 'F'" +
            " AND b.pat_no = r.pat_no" +
            " AND r.result is null" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode in ('" + mcode.Replace(",","','") + "')" +
            " AND r.pat_no = t.pat_no" +
            " AND r.lab_result_seq = t.lab_result_seq" +
            " AND len(t.lab_result_txt) > 0" +
            " AND lower(t.lab_result_txt) not like '%cancel%'" +
            " AND lower(t.lab_result_txt) not like '%correction%'" +
            " AND t.lab_result_txt_order = 0" +
            " AND t.note_no = 0" +
            " ORDER BY b.collect_dttm desc";
            SqlCommand sqlm = new SqlCommand(mySql, conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labuDt = (DateTime)rsm[0];
                resultu = rsm[1].ToString();
            }
            rsm.Close();            
            sqlm = new SqlCommand(mySql, conn_mindH);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labhDt = (DateTime)rsm[0];
                resulth = rsm[1].ToString();
            }
            rsm.Close();
            SqlCommand sql = new SqlCommand("SELECT DISTINCT LabDate,LabValue" +
            " FROM LabValues" +
            " WHERE PatientID = " + ID +
            " AND LabNum in (" + labnum + ")" +
            " AND Len(LabValue) > 0" +
            " ORDER BY LabDate desc", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
                labeDt = (DateTime)rs[0];
                resulte = rs[1].ToString();
            }
            rs.Close();
            
            if (labuDt > labhDt && labuDt > labeDt) result = resultu;
            else if (labhDt > labuDt && labhDt > labeDt) result = resulth;
            else result = resulte;
            return result;
        }
        
        // Method:      GetLabCMV
        //
        // Parameters:  MRN, ID, conn_mindU, conn_mindH, conn_max
        //
        // Description: get lab CMV result
        //
        public static string GetLabCMV(String MRN, String ID, SqlConnection conn_mindU, SqlConnection conn_mindH, SqlConnection conn_max)
        {
            String cmvGr = GetLabStatus(MRN,ID,"CMVGR","164",conn_mindU,conn_mindH,conn_max);
            String cmvRes = GetLabStatus(MRN,ID,"CMVRES","59",conn_mindU,conn_mindH,conn_max);
            if (cmvGr.ToLower().IndexOf("pos") > -1 || cmvRes.ToLower().IndexOf("pos") > -1) return "Positive";            
            else return GetLabStatus(MRN,ID,"CMVGR,CMVRES","164,59",conn_mindU,conn_mindH,conn_max);
        }
        
        // Method:      GetLabStatus
        //
        // Parameters:  MRN, ID, mcode, labnum, conn_mindU, conn_mindH, conn_max
        //
        // Description: get lab result
        //
        public static string GetLabStatus(String MRN, String ID, String mcode, String labnum, SqlConnection conn_mindU, SqlConnection conn_mindH, SqlConnection conn_max)
        {
            String mySql,resultu="",resulth="",resulte="",result="";
            DateTime labuDt=Convert.ToDateTime("1/1/1900"),labhDt=labuDt,labeDt=labuDt;
            
            mySql = "SELECT DISTINCT b.collect_dttm,r.result,t.lab_result_txt" +
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r,lab_result_txt t,mcode m" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = b.pat_no" +
            " AND b.result_status = 'F'" +
            " AND b.pat_no = r.pat_no" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode in ('" + mcode.Replace(",","','") + "')" +
            " AND r.pat_no = t.pat_no" +
            " AND r.lab_result_seq = t.lab_result_seq" +
            " AND lower(t.lab_result_txt) not like '%cancel%'" +
            " AND lower(t.lab_result_txt) not like '%correction%'" +
            " AND len(rtrim(t.lab_result_txt)) > 0" +
            " AND t.lab_result_txt_order = 0" +
            " AND t.note_no = 0" +
            " ORDER BY b.collect_dttm desc";
            SqlCommand sqlm = new SqlCommand(mySql, conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labuDt = (DateTime)rsm[0];
                if (rsm[1].ToString().Length > 0) resultu = rsm[1].ToString();
                else resultu = rsm[2].ToString();
            }
            rsm.Close();            
            sqlm = new SqlCommand(mySql, conn_mindH);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labhDt = (DateTime)rsm[0];
                if (rsm[1].ToString().Length > 0) resulth = rsm[1].ToString();
                else resulth = rsm[2].ToString();
            }
            rsm.Close();
            SqlCommand sql = new SqlCommand("SELECT DISTINCT LabDate,LabValue" +
            " FROM LabValues" +
            " WHERE PatientID = " + ID +
            " AND LabNum in (" + labnum + ")" +
            " AND Len(LabValue) > 0" +
            " ORDER BY LabDate desc", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
                labeDt = (DateTime)rs[0];
                resulte = rs[1].ToString();
            }
            rs.Close();
            
            if (labuDt > labhDt && labuDt > labeDt) result = resultu;
            else if (labhDt > labuDt && labhDt > labeDt) result = resulth;
            else result = resulte;
            return result;
        }
        
        // Method:      GetUserInfo
        //
        // Parameters:  col, user_id, conn_maxStr
        //
        // Description: get User info
        //
        public static string GetUserInfo(String col, String user_id, String conn_maxStr)
        {
            String val = "";
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlCommand sql = new SqlCommand("SELECT " + col + " FROM Users WHERE UserLogin = '" + user_id + "'", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read()) val = rs[0].ToString();
            rs.Close();
            conn_max.Close();
            return val;
        }
        
        // Method:      GetEmployeeInfo
        //
        // Parameters:  col, user_id, app, conn_maxStr
        //
        // Description: get employee info
        //
        public static string GetEmployeeInfo(String col, String user_id, String app, String conn_maxStr)
        {
            String val = "";
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlCommand sql = new SqlCommand("SELECT " + col + " FROM " + app + "Employees WHERE EmployeeLogin = '" + user_id + "'", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read()) val = rs[0].ToString();
            rs.Close();
            conn_max.Close();
            return val;
        }
        
        // Method:      GetEmployeeFlag
        //
        // Parameters:  flag, user_id, app, conn_maxStr
        //
        // Description: get employee info
        //
        public static bool GetEmployeeFlag(String flag, String user_id, String app, String conn_maxStr)
        {
            bool val = false;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlCommand sql = new SqlCommand("SELECT isnull(" + flag + ",0) FROM " + app + "Employees WHERE EmployeeLogin = '" + user_id + "'", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read()) val = (bool)rs[0];
            rs.Close();
            conn_max.Close();
            return val;
        }

        // Method:      SendMail
        //
        // Parameters:  mFrom, mTo, mBcc, mSubject, mBody
        //
        // Description: send mail
        //
        public static void SendMail(string mFrom, string mTo, string mBcc, string mSubject, string mBody)
        {
            MailMessage message = new MailMessage();
            message.From = new MailAddress(mFrom);
            mTo = mTo.Replace(",",";");
            foreach (string addr in mTo.Split(';')) message.To.Add(new MailAddress(addr));
            if (mBcc.Trim().Length > 0) message.Bcc.Add(new MailAddress(mBcc));
            message.Subject = mSubject;
            message.Body = mBody.Replace("\n", "<BR>");
            message.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("mailhost.mcis.washington.edu");
            client.Send(message);
        }

        // Method:      SendMailAtt
        //
        // Parameters:  mFrom, mTo, mBcc, mSubject, mBody, mAtt1, mAtt2, mAtt3, mAtt4
        //
        // Description: send mail attachments
        //
        public static void SendMailAtt(string mFrom, string mTo, string mBcc, string mSubject, string mBody, string mAtt1, string mAtt2, string mAtt3, string mAtt4)
        {
            MailMessage message = new MailMessage();
            message.From = new MailAddress(mFrom);
            mTo = mTo.Replace(",",";");
            foreach (string addr in mTo.Split(';')) message.To.Add(new MailAddress(addr));
            if (mBcc.Trim().Length > 0) message.Bcc.Add(new MailAddress(mBcc));
            message.Subject = mSubject;
            message.Body = mBody.Replace("\n", "<BR>");
            message.IsBodyHtml = true;
            Attachment attFile = new Attachment(mAtt1);
            message.Attachments.Add(attFile);
            if (mAtt2.Trim().Length > 0)
            {
                attFile = new Attachment(mAtt2);
                message.Attachments.Add(attFile);
            }
            if (mAtt3.Trim().Length > 0)
            {
                attFile = new Attachment(mAtt3);
                message.Attachments.Add(attFile);
            }
            if (mAtt4.Trim().Length > 0)
            {
                attFile = new Attachment(mAtt4);
                message.Attachments.Add(attFile);
            }
            SmtpClient client = new SmtpClient("mailhost.mcis.washington.edu");
            client.Send(message);
        }
        
        // Method:      getDx
        //
        // Description: get diagnosis
        //
        public static string getDx(String dx,String dxSpec,bool iipAIP,bool iipBOOP,bool iipDIP,bool iipIPF,bool iipNIP,bool iipLIP,bool iipRB)
        {
            String de = "";
            if (dx == "IDIOPATHIC INTERSTITIAL PNEUMONIA")
            {
                if (iipAIP) de = de + ", Acute interstitial pneumonia";
                if (iipBOOP) de = de + ", BOOP";
                if (iipDIP) de = de + ", Desquamative interstitial pneumonia";
                if (iipIPF) de = de + ", IPF";
                if (iipNIP) de = de + ", Nonspecific interstitial pneumonia";
                if (iipLIP) de = de + ", LIP";
                if (iipRB) de = de + ", Respiratory bronchiolitis-associated interstitial lung disease";
                if (de.Length > 0) dx = dx + " (" + de.Substring(2) + ")";
            }
            if (dxSpec.Length > 0) dx = dx + " " + dxSpec;
            return dx;
        }

        // Method:      getTime
        //
        // Parameters:  dateTime
        //
        // Description: get time of datetime
        //
        public static string getTime(String dateTime)
        {
            String time = "";
            if (dateTime.Length > 0)
            {
                if (dateTime.IndexOf(" ") > -1) return dateTime.Substring(dateTime.IndexOf(" ")+1);
                else return time;
            }
            else return time;
        }        

        // Method:      trimTime
        //
        // Parameters:  dateTime
        //
        // Description: trim time off datetime
        //
        public static string trimTime(String dateTime)
        {
            if (dateTime.Length > 0)
            {
                if (dateTime.IndexOf(" ") > -1) return dateTime.Substring(0,dateTime.IndexOf(" "));
                else return dateTime;
            }
            else return dateTime;
        }        
        
        // Method:      trim12AM
        //
        // Parameters:  dateTime
        //
        // Description: trim 12AM off datetime
        //
        public static string trim12AM(String dateTime)
        {
            if (dateTime.Length > 0)
            {
                if (dateTime.IndexOf("12:00:00 AM") > -1) return dateTime.Substring(0,dateTime.IndexOf(" "));
                else return dateTime;
            }
            else return dateTime;
        }
        
        // Method:      sqlDt
        //
        // Parameters:  dt
        //
        // Description: replace blank date with null
        //
        public static string sqlDt(String dt)
        {
            if (dt.Length > 0) return "'" + dt + "'";
            else return "null";
        }
        
        // Method:      sqlStr
        //
        // Parameters:  str
        //
        // Description: replace apostrophes and quotes to make string compatible with SQL
        //
        public static string sqlStr(String str)
        {
            return str.Replace("'","''").Replace("\"","&quot;");
        }
        
        // Method:      lungWaitList
        //
        // Parameters:  status, sort, conn_minduStr, conn_mindhStr, conn_max, conn_max1
        //
        // Description: creates lung waiting list
        //
        public static String lungWaitList(String status,String sort,String conn_minduStr,String conn_mindhStr,SqlConnection conn_max,SqlConnection conn_max1)
        {
            String htm,sqls,patientId,MRN,pStatus="",shx,cmv,cmr,uag,pType,maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString();
            DateTime nowDt=DateTime.Now;
            double cpra;
            bool newTier=false;
            int pTier;
            SqlCommand sql1;
            SqlDataReader rs1=null;
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = conn_minduStr;
            conn_mindU.Open();
            SqlConnection conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = conn_mindhStr;
            conn_mindH.Open();
            int cnt=0;
            htm = "<head><style type='text/css'>"+
            "table { page-break-inside:auto }"+
            "thead { display:table-header-group }"+
            "tr    { page-break-inside:avoid; page-break-after:auto }"+
            "</style></head>"+
            "<div bgcolor=white align=center style='font:10pt Arial'>"+
            "<b>UWMC Lung Transplant Program<br>"+status+" Patients on Waiting List as of "+DateTime.Now+"</b>";
            
            if (status == "Activated") sqls = "Status = 'Activated' AND StopDate is null";
            else if (status == "Status 7") sqls = "Status = 'Activated' AND StopDate is null AND UNOSStatus = 'Status 7'";
            else if (status == "Active") sqls = "Status = 'Activated' AND StopDate is null AND LungPatientStatus = 'Active - Lung List'";
            else sqls = "Status = '" + status + "'";
            
            if (sort == "LASScore") sqls = sqls + " ORDER BY UNOSStatus,LASScore desc";
            else if (sort == "PatientName") sqls = sqls + " ORDER BY UNOSStatus,PatientName";
            else if (sort == "ABO") sqls = sqls + " ORDER BY UNOSStatus,ABO,LASScore desc";
            else if (sort == "MD") sqls = sqls + " ORDER BY UNOSStatus,Attending,LASScore desc";

            SqlCommand sql = new SqlCommand("SELECT *,age=cast(datediff(day,DOB,'"+nowDt+"')/365.25 as int)"+
            " FROM LungWaiting"+
            " WHERE " + sqls,conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            while (rs.Read())
            {
                cpra = 0;
                sql1 = new SqlCommand("SELECT * FROM LungPRA WHERE ReferralID = "+rs["ReferralID"]+" ORDER BY PRADate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    if (double.TryParse(rs1["C"].ToString().Trim().Replace("!",""),out cpra)) cpra = Convert.ToDouble(rs1["C"].ToString().Trim().Replace("!",""));
                }
                rs1.Close();
                if (cpra >= 30 || rs["CrossMatchRqed"].ToString() == "Yes")
                {
                    if (cnt == 0)
                    {
                        htm = htm + "<p/><font size=1>Sensitized Patients - Please Consider Possibility of Recipient for Transplant if Crossmatch/Virtual Crossmatch is Negative.</font><br>"+
                        "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>"+
                        "<tr bgcolor=lightyellow>"+
                        "<td align=center><b>Name</td>"+
                        "<td align=center><b>MRN</td>"+
                        "<td align=center><b>Age</td>"+
                        "<td><b>ABO</td>"+
                        "<td><b>CMV</td>"+
                        "<td><b>Ht</td>"+
                        "<td><b>IBW</td>"+
                        "<td><b>ABW</td>"+
                        "<td><b>CPRA</td>"+
                        "<td align=center><b>XM</td>"+
                        "<td><b>LAS</td></tr>";
                    }
                    ++cnt;                    
                    patientId = rs["PatientID"].ToString();
                    MRN = "U"+rs["HospitalNum"].ToString().Replace("-","");
                    if ((String)rs["UNOSStatus"] != pStatus && (String)rs["UNOSStatus"] == "Status 7") htm = htm + "<tr><td colspan=11 bgcolor=lightyellow align=center><b>Status 7</b></td></tr>";
                    htm = htm + "<tr valign=top><td align=center>"+rs["PatientName"]+"</td>"+
                    "<td align=center><a target=_blank href="+maxUrl+"/lung/default.aspx?tab=pretx&page=vbs/lung/pre-tx/unosActiv.asp&Referral="+rs["ReferralID"]+"&ID="+patientId+"&MRN="+MRN+">"+MRN+"</a></td>"+
                    "<td align=center>"+rs["age"]+"</td>"+
                    "<td>"+rs["ABO"].ToString()+"&nbsp;</td><td>";
                    cmv = GetLabCMV(MRN,patientId,conn_mindU,conn_mindH,conn_max1);
                    if (cmv.Length > 0) htm = htm + cmv.Trim().Substring(0,3);
                    htm = htm + "&nbsp;</td><td>"+rs["cmHeight"].ToString()+"&nbsp;</td><td>";
                    if (rs["IdealBodyWeight"].ToString().Length > 0) htm = htm + Math.Round(Convert.ToSingle(rs["IdealBodyWeight"]));
                    htm = htm + "&nbsp;</td><td>";
                    if (rs["kgWeight"].ToString().Length > 0) htm = htm + Math.Round(Convert.ToSingle(rs["kgWeight"]));
                    htm = htm + "&nbsp;</td><td>" + cpra + "</td><td align=center>";
                    cmr = rs["CrossMatchRqed"].ToString();
                    if (cmr == "Yes") cmr = "XM";
                    else if (cmr == "No") cmr = "No XM";
                    htm = htm + cmr + "</td>"+
                    "<td>"+rs["LASScore"].ToString()+"&nbsp;</td></tr>";
                    pStatus = (String)rs["UNOSStatus"];
                }
            }
            rs.Close();
            cnt = 0;
            pStatus = "";
            htm = htm + "</table><p/><table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>"+
            "<thead><tr><td colspan=17 align=center><b>** FOR ALL CF PATIENTS, CALL Moira Aitken, MD for CF study lung procurement - Pager: 206-994-6008 Cell: 206-518-3413</td></tr>"+
            "<tr bgcolor=lightyellow>"+
            "<td align=center><b>#</td>"+
            "<td align=center><b>Name<br>MRN<br>Age</td>"+
            "<td align=center><b>LAS<br>Listed</td>"+
            "<td align=center><b>ABO<br>CMV</td>"+
            "<td align=center><b>Ht<br>IBW<br>ABW</td>"+
            "<td align=center><b>Diagnosis<br>Surg Hx</td>"+
            "<td align=center><b>PA/m/PVR</td>"+
            "<td align=center><b>Lung</td>"+
            "<td align=center><b>XM<br>CPRA</td>"+
            "<td align=center><b>UA</td>"+
            "<td align=center><b>Contact</td>"+
            "<td align=center><b>Comments</td></thead></tr>";
            sql = new SqlCommand("SELECT *,age=cast(datediff(day,DOB,'"+nowDt+"')/365.25 as int)"+
            " FROM LungWaiting"+
            " WHERE " + sqls,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                ++cnt;
                patientId = rs["PatientID"].ToString();
                MRN = "U"+rs["HospitalNum"].ToString().Replace("-","");
                if ((String)rs["UNOSStatus"] != pStatus && (String)rs["UNOSStatus"] == "Status 7") htm = htm + "<tr><td colspan=17 bgcolor=lightyellow align=center><b>Status 7</b></td></tr>";
                htm = htm + "<tr valign=top><td align=center>"+cnt+"</td>"+
                "<td align=center>"+rs["PatientName"]+
                "<br><a target=_blank href="+maxUrl+"/lung/default.aspx?tab=pretx&page=vbs/lung/pre-tx/unosActiv.asp&Referral="+rs["ReferralID"]+"&ID="+rs["PatientID"]+"&MRN="+MRN+">"+MRN+"</a>"+
                "<br>"+rs["age"]+"</td>"+
                "<td align=center>"+rs["LASScore"].ToString()+
                "<br>"+String.Format("{0:MM/dd/yy}",rs["FirstListed"])+"</td>"+
                "<td align=center nowrap>"+rs["ABO"].ToString();
                cmv = GetLabCMV(MRN,patientId,conn_mindU,conn_mindH,conn_max1);
                if (cmv.Length > 0) htm = htm + "<br>" + cmv.Trim().Substring(0,3);
                htm = htm + "</td><td align=center>"+rs["cmHeight"].ToString();
                if (rs["IdealBodyWeight"].ToString().Length > 0) htm = htm + "<br>" + Math.Round(Convert.ToSingle(rs["IdealBodyWeight"]));
                if (rs["kgWeight"].ToString().Length > 0) htm = htm + "<br>" + Math.Round(Convert.ToSingle(rs["kgWeight"]));
                htm = htm + "</td><td>"+rs["PrimDx"].ToString()+" "+rs["PrimDxSpecify"].ToString();
                shx = "";
                sql1 = new SqlCommand("SELECT * FROM PreTxLungClinical WHERE ReferralID = "+rs["ReferralID"],conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    if ((bool)rs1["PrevPneureduction"]) shx = shx + ", Pneumoreduction";
                    if ((bool)rs1["PrevPTSurgNodule"]) shx = shx + ", Pneumothorax Surgery-Nodule";
                    if ((bool)rs1["PrevPTDecortication"]) shx = shx + ", Pneumothorax Decortication";
                    if ((bool)rs1["PrevPneumonectomy"]) shx = shx + ", Pneumonectomy";
                    if ((bool)rs1["PrevLobectomy"]) shx = shx + ", Lobectomy";
                    if ((bool)rs1["PrevLThoracotomy"]) shx = shx + ", Left Thoracotomy";
                    if ((bool)rs1["PrevRThoracotomy"]) shx = shx + ", Right Thoracotomy";
                    if ((bool)rs1["PrevLThoracoscopy"]) shx = shx + ", Left Thoracoscopy";
                    if ((bool)rs1["PrevRThoracoscopy"]) shx = shx + ", Right Thoracoscopy";
                    if (rs1["PrevLungSurgSpec"].ToString().Trim().Length > 0) shx = shx + ", " + rs1["PrevLungSurgSpec"];
                    if ((bool)rs1["PrevCABG"]) shx = shx + ", CABG";
                    if ((bool)rs1["PrevValveRep"]) shx = shx + ", Valve Replacement/Repair";
                    if ((bool)rs1["PrevCongenital"]) shx = shx + ", Congenital";
                    if ((bool)rs1["PrevLVentRemodel"]) shx = shx + ", Left Ventricular Remodeling";
                    if (rs1["PrevCardiacSurgSpec"].ToString().Trim().Length > 0) shx = shx + ", " + rs1["PrevCardiacSurgSpec"];
                }
                rs1.Close();
                if (shx.Length > 0) htm = htm + "<br><br>Re-Op: " + shx.Substring(2);
                htm = htm + "</td><td>";
                sql1 = new SqlCommand("SELECT * FROM LungRcath WHERE ReferralID = "+rs["ReferralID"]+" ORDER BY RCathDate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    htm = htm + rs1["PASys"].ToString()+"/"+rs1["PADia"].ToString()+", "+rs1["PAMean"].ToString();
                    if (rs1["PCWMean"].ToString().Length > 0) htm = htm + " wedge "+rs1["PCWMean"];
                    if (rs1["PVR"].ToString().Length > 0) htm = htm + " PVR "+rs1["PVR"];
                }
                rs1.Close();
                htm = htm + "&nbsp;</td><td>";
                if ((String)rs["Organ"] == "Lung&Heart") htm = htm + "Heart/Lung ";
                sql1 = new SqlCommand("SELECT * FROM LungCommitteeConf WHERE ReferralID = "+rs["ReferralID"]+" ORDER BY Committee desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) htm = htm + rs1["OrganSubType"].ToString();
                rs1.Close();
                sql1 = new SqlCommand("SELECT * FROM LungAdditionalStudies WHERE ReferralID = "+rs["ReferralID"]+" AND Study = 'CXR' ORDER BY StudyDate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) htm = htm + "<br>"+rs1["Findings"].ToString().Replace("\n","<br>");
                rs1.Close();
                htm = htm + "&nbsp;</td><td nowrap align=center>";
                cmr = rs["CrossMatchRqed"].ToString();
                if (cmr == "Yes") cmr = "XM";
                else if (cmr == "No") cmr = "No XM";
                htm = htm + cmr;
                sql1 = new SqlCommand("SELECT * FROM LungPRA WHERE ReferralID = "+rs["ReferralID"]+" ORDER BY PRADate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) htm = htm + "<br>CPRA " + rs1["C"].ToString() + "<br>" + String.Format("{0:MM/dd/yy}",rs1["PRADate"]);
                rs1.Close();
                htm = htm + "&nbsp;</td><td>";
                uag = "";
                pType = "";
                pTier = 0;
                sql1 = new SqlCommand("SELECT AntigenType,Tier=1,AgVal=cast(replace(replace(replace(AgValue,'*',''),'N',''),':','.') as float),AgValue FROM LungUnacceptableAg WHERE ReferralID = "+rs["ReferralID"]+
                " UNION SELECT AntigenType,Tier=2,AgVal=cast(replace(replace(replace(AgValue,'*',''),'N',''),':','.') as float),AgValue FROM max_adm.LungUnacceptableAgSecTier WHERE ReferralID = "+rs["ReferralID"]+
                " ORDER BY Tier,AntigenType,AgVal",conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    if (pType != (String)rs1["AntigenType"] || pTier != (int)rs1["Tier"])
                    {
                        if (pTier != (int)rs1["Tier"]) uag = uag + "</td></tr><tr><td align=center nowrap><b>Tier " + rs1["Tier"] + "</td><td><b>Values</td></tr>";
                        uag = uag + "<tr valign=top><td align=center>" + rs1["AntigenType"] + "</td><td>";
                        newTier = true;
                    }
                    if (!newTier) uag = uag + " - ";
                    uag = uag + rs1["AgValue"];
                    pType = (String)rs1["AntigenType"];
                    pTier = (int)rs1["Tier"];
                    newTier = false;
                }
                rs1.Close();
                if (uag.Length > 0) htm = htm + "<table border=1 CELLPADDING=1 CELLSPACING=0 style='font:7pt Arial'>" + uag + "</td></tr></table>";
                htm = htm + "&nbsp;</td><td>";
                if (rs["TMP_ADDR_LINE_1"].ToString().Length > 0 && (DateTime)rs["TMP_ADDR_START_DT"] <= nowDt && (DateTime)rs["TMP_ADDR_END_DT"] >= nowDt)
                {
                    htm = htm + rs["TMP_ADDR_LINE_1"];
                    if (rs["TMP_ADDR_LINE_2"].ToString().Length > 0) htm = htm + "<br>" + rs["TMP_ADDR_LINE_2"];
                    if (rs["TMP_ADDR_LINE_3"].ToString().Length > 0) htm = htm + "<br>" + rs["TMP_ADDR_LINE_3"];
                    htm = htm + "<br>" + rs["TMP_CITY"].ToString() + ", " + rs["TMP_STATE"].ToString() + " " + rs["TMP_ZIP"].ToString();
                }
                else if (rs["IsWaitingZip"].ToString() == "No" && rs["LocalAddress"].ToString().Length > 0) htm = htm + rs["LocalAddress"];
                else htm = htm + rs["City"].ToString() + ", " + rs["State"].ToString();
                if (rs["HomePhone"].ToString().Length > 0) htm = htm + "<br>Home: " + rs["HomePhone"];
                if (rs["CellPhone"].ToString().Length > 0) htm = htm + "<br>Cell: " + rs["CellPhone"];
                if (rs["WorkPhone"].ToString().Length > 0) htm = htm + "<br>Work: " + rs["WorkPhone"];
                if (rs["AltPhone"].ToString().Length > 0) htm = htm + "<br>Alt: " + rs["AltPhone"];
                if (rs["Pager"].ToString().Length > 0) htm = htm + "<br>Alt: " + rs["Pager"];
                if (rs["Fax"].ToString().Length > 0) htm = htm + "<br>Alt: " + rs["Fax"];
                if (rs["TravelTime"].ToString().Length > 0) htm = htm + "<br>Travel Time: " + rs["TravelTime"];
                htm = htm + "</td><td>";
                if (rs["WaitlistComment"].ToString().Length > 0) htm = htm + rs["WaitlistComment"].ToString().Replace("\n","<br>");
                if (rs["ResearchComment"].ToString().Length > 0) htm = htm + "<br>" + rs["ResearchComment"].ToString().Replace("\n","<br>");
                htm = htm + "&nbsp;</td></tr>";
                pStatus = (String)rs["UNOSStatus"];
            }
            rs.Close();
            conn_mindU.Close();
            conn_mindH.Close();
            htm = htm + "</table>";
            sql = new SqlCommand("SELECT Comment FROM max_adm.LungWaitListComment",conn_max1);
            rs = sql.ExecuteReader();
            rs.Read();
            if (rs[0].ToString().Length > 0) htm = htm + "<br>" + rs[0].ToString().Replace("\n","<br>");
            rs.Close();
            return htm+"</div>";
        }
        
        // Method:      heartWaitList
        //
        // Parameters:  sortBy, notif, conn_minduStr, conn_mindhStr, conn_max, conn_max1
        //
        // Description: creates heart waiting list
        //
        public static String heartWaitList(String sortBy,int notif,double donorWt,double donorHt,String conn_minduStr,String conn_mindhStr,SqlConnection conn_max,SqlConnection conn_max1)
        {
            String pctDiff="",cmtDiff="",htm,MRN,patientId,unit,unitPh,UNOSStatus,XMatch,PRA,CPRA,C1q,C1qDesc,RHC,Echo,pCardSurg,uag,eventType,eventVal,maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString();
            DateTime nowDt=DateTime.Now;
            double weight,bmi;
            int pat=0,cnt;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlCommand sqlm;
            SqlDataReader rsm=null;
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = conn_minduStr;
            conn_mindU.Open();
            htm = "<head><style type='text/css'>"+
            "table { page-break-inside:auto }"+
            "thead { display:table-header-group }"+
            "tr    { page-break-inside:avoid; page-break-after:auto }"+
            "</style></head>"+
            "<div bgcolor=white align=center style='font:10pt Arial'>"+
            "<b>UWMC Heart Transplant Program<br>Patients on Waiting List as of "+DateTime.Now+"</b><br>Text Dr. April for all TX 206-234-2796";
            if (notif == 0) htm = htm + "<br><a href=\"heartWaitList.aspx?sortBy=" + sortBy + "&donorWt=" + donorWt + "&donorHt=" + donorHt + "&ex=1\"><font size=1>Export to Excel</font></a>";
            htm = htm + "<table border=1 cellpadding=2 cellspacing=0 style='font:9pt Arial'><thead>";
            if (sortBy.Length == 0) sortBy = "wl.StatusSortSeq,Replace(Replace(p.ABO,'O','1'),'AB','Z'),PatientName";
            if (notif == 0)
            {
                htm = htm + "<form action=\"heartWaitList.aspx?sortBy=" + sortBy + "\" method=post>";
                pctDiff = "<br>% Diff";
                cmtDiff = "<br>CM Diff";
            }
            htm = htm + "<tr bgcolor=lightyellow><td align=center colspan=2><b>Name<br>MRN<br>Age<br>Unit<br>Attending</td><td align=center nowrap><b>Status<br>ABO<br>30 Day VAD<br>Expand Trial<br>1st Hep C Consent</td>"+
            "<td align=center><b>MCS</td><td align=center nowrap><b>Wt" + pctDiff + "</td><td align=center nowrap><b>Ht" + cmtDiff + "</td>"+
            "<td align=center><b>BMI</td><td align=center><b>RCath<br>ECHO</td><td align=center><b>XM<br>PRA<br>UAs</td><td align=center nowrap><b>Comments</td><td align=center><b>Dx<br>Surg Hx<br>Sternotomies<br>CIED</td>"+
            "<td align=center><b>Residence<br>Contacts</td></tr>";
            if (notif == 0)
            {
                htm = htm + "<tr bgcolor=lightyellow>"+
                "<td colspan=4 align=right><font color=purple><b>Enter Donor Wt (kg) >></td><td align=right><input type=text size=3 name=donorWt value='" + donorWt + "' style='font:9pt Arial'></td>"+
                "<td align=left><input type=text size=3 name=donorHt value='" + donorHt + "' style='font:9pt Arial'></td><td colspan=6 align=left><font color=purple><b><< Enter Donor Ht (cm)"+
                "&nbsp;&nbsp;&nbsp;<input type=submit name=btnSubmit value=Recalculate style='font:9pt Arial'></td></tr>";
            }
            htm = htm + "</form></thead>";
            sql = new SqlCommand("SELECT PatientName=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),a.Name,MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,age=cast(datediff(day,d.DOB,getdate())/365.25 as int)"+
            ",d.City,d.State,d.HomePhone,d.CellPhone,d.WorkPhone,d.TravelTime,d.NumHeartTx,d.Flag,FlagStart=isnull(d.FlagStartDate,'12/31/9999'),FlagEnd=isnull(d.FlagEndDate,'12/31/9999'),f.FirstListed,w.ReferralID,w.ReferralDate,w.Organ,Status=Replace(wl.UNOSStatus,'Status ','')"+
            ",C1qDesc=p.C1q,p.ABO,p.ABODate,Weight=isnull(ew.EventVal,p.KgWeight),Height=isnull(eh.EventVal,p.cmHeight),p.MechSptDevice,p.ImplantDate,EchoDate=isnull(p.EchoDate,'1/1/1900'),p.EchoEF,p.EchoRA,p.EchoPAP,p.HepConsent"+
            ",p.Arrhythmia,p.PreventArrhythmia,p.MI,p.OtherMedHx,p.CrossMatchRqed,p.VCrossMatchRqed,p.InotropicSupport,p.ExpandTrail,p.VAD30Day,p.PrimDx,p.PrimDxSpecify,p.PrevSternotomies,WaitlistComment=isnull(p.WaitlistComment,'')"+
            ",p.PrevCardiacSurg,p.PrevCABG,p.PrevValveRep,p.PrevCongenital,p.PrevLVentRemodel,p.PrevCardiacSurgSpec,p.PrevOtherSurg,p.PrevOtherSurgDetail,p.Devices"+
            " FROM PatientDemographic d"+
            " left join heartCE ew on d.PatientID = ew.PatientID AND ew.Event = 'Weight'"+
            " left join heartCE eh on d.PatientID = eh.PatientID AND eh.Event = 'Height'"+
            ",WorkupHeart w"+
            " left join max_adm.qHeartFirstListed f on w.ReferralID = f.ReferralID"+
            " left join PreTxHeartClinical p on w.ReferralID = p.ReferralID"+
            " left join HeartWaitList wl on w.ReferralID = wl.ReferralID AND wl.StopDate is null AND wl.StartDate = (SELECT max(wl2.StartDate) FROM HeartWaitList wl2 WHERE wl.ReferralID = wl2.ReferralID AND wl2.StopDate is null)"+
            " left join HeartAttendings a ON w.SurgeonUPIN = a.UPIN"+
            " WHERE d.HeartPatient = 1"+
            " AND d.HeartPatientStatus in ('Active - Heart List','Status 7')"+
            " AND d.PatientID = w.PatientID"+
            " AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID AND w1.Status <> 'Inactive')"+
            " ORDER BY " + sortBy,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                ++pat;
                MRN = (String)rs["MRN"];
                patientId = rs["PatientID"].ToString();
                unit = "";
                PRA = "";
                C1qDesc = "";
                RHC = "";
                Echo = "";
                uag = "";
                weight = 0;
                bmi = 0;
                pctDiff = "";
                cmtDiff = "";
                pCardSurg = "";
                eventType = "";
                eventVal = "";
                sqlm = new SqlCommand("SELECT trim(t.unit_cd)" +
                " FROM sv_ip i,sv s,transfer t" +
                " WHERE i.pat_no = '" + MRN + "'" +
                " AND isnull(i.disch_dt,'') = ''" +
                " AND i.pat_no = s.pat_no" +
                " AND i.sv_seq = s.sv_seq" +
                " AND s.pat_no = t.pat_no" +
                " AND s.sv_seq = t.sv_seq" +
                " AND isnull(t.eff_thru_dttm,'') = ''" +
                " AND t.last_trans = 'y'",conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read())
                {
                    unit = (String)rsm[0];
                    unitPh = "";
                    if (unit == "5NE") unitPh = "2065984500";
                    else if (unit == "5SE") unitPh = "2065986500";
                    else if (unit == "5SA") unitPh = "2065973500";
                    unit = "<font color=red>" + unit + "</font> " + unitPh;
                }
                rsm.Close();
                cnt = 0;
                sql1 = new SqlCommand("SELECT TOP 2 PRADate,CPRA=C,C1q" +
                " FROM HeartPRA" +
                " WHERE ReferralID = " + rs["ReferralID"] +
                " ORDER BY PRADate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    if (cnt > 0) PRA = PRA + "<br>";
                    PRA = PRA + function.trimTime(rs1["PRADate"].ToString());
                    if (rs1["CPRA"].ToString().Trim().Length > 0)
                    {
                        CPRA = rs1["CPRA"].ToString().Trim();
                        if (CPRA.IndexOf("%") < 0 && CPRA.Length < 4) CPRA = CPRA + "%";
                        PRA = PRA + "&nbsp;&nbsp;CPRA " + CPRA;
                    }
                    if (rs1["C1q"].ToString().Trim().Length > 0)
                    {
                        C1q = rs1["C1q"].ToString().Trim();
                        if (C1q.IndexOf("%") < 0 && C1q.Length < 4) C1q = C1q + "%";
                        PRA = PRA + "&nbsp;&nbsp;C1q " + C1q;
                    }
                    ++cnt;
                }
                rs1.Close();
                if (rs["C1qDesc"].ToString().Trim().Length > 0) C1qDesc = "C1q: " + rs["C1qDesc"].ToString().Replace("\n","<br>") + "<br>";
                sql1 = new SqlCommand("SELECT * FROM HeartRCath" +
                " WHERE ReferralID = " + rs["ReferralID"] +
                " AND RCathDate <> '1/1/1900'" +
                " ORDER BY RCathDate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) RHC = "RCath "+function.trimTime(rs1["RCathDate"].ToString())+"<br>PA "+rs1["PASys"]+"/"+rs1["PADia"]+":"+rs1["PAMean"]+"&nbsp;&nbsp;TPG "+rs1["TPG"]+"&nbsp;&nbsp;PVR "+rs1["PVR"];
                rs1.Close();
                if ((DateTime)rs["EchoDate"] != Convert.ToDateTime("1/1/1900")) Echo = "ECHO "+function.trimTime(rs["EchoDate"].ToString())+"<br>EF "+rs["EchoEF"]+"&nbsp;&nbsp;RA "+rs["EchoRA"]+"&nbsp;&nbsp;PA "+rs["EchoPAP"];
                sql1 = new SqlCommand("SELECT * FROM HeartUA WHERE ReferralID = " + rs["ReferralID"] + " AND AntigenTier = 1 AND Len(RTrim(Antigens)) > 0 ORDER BY AntigenType",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.HasRows) uag = "<tr><td align=center><b>UA</td><td><b>Values</td></tr>";
                while (rs1.Read()) uag = uag + "<tr valign=top><td align=center>" + rs1["AntigenType"] + "</td><td>" + rs1["Antigens"] + "</td></tr>";
                rs1.Close();
                sql1 = new SqlCommand("SELECT * FROM HeartUA WHERE ReferralID = " + rs["ReferralID"] + " AND AntigenTier = 2 AND Len(RTrim(Antigens)) > 0 ORDER BY AntigenType",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.HasRows) uag = uag + "<tr><td align=center><b>WUA</td><td><b>Values</td></tr>";
                while (rs1.Read()) uag = uag + "<tr valign=top><td align=center>" + rs1["AntigenType"] + "</td><td>" + rs1["Antigens"] + "</td></tr>";
                rs1.Close();
                UNOSStatus = function.trimTime(rs["FirstListed"].ToString());
                if (rs["Status"].ToString().Length > 0) UNOSStatus = rs["Status"] + "<br>" + UNOSStatus;
                if (rs["VCrossMatchRqed"].ToString() == "Yes") XMatch = "XMatch Virtual";
                else if (rs["CrossMatchRqed"].ToString() == "Yes") XMatch = "XMatch Yes";
                else XMatch = "XMatch No";
                if (rs["Weight"].ToString().Length > 0)
                {
                    if (rs["Height"].ToString().Length > 0)
                    {
                        if (notif == 0)
                        {
                            pctDiff = "<br>" + Math.Round((donorWt - Convert.ToSingle(rs["Weight"]))/Convert.ToSingle(rs["Weight"]) * 100,0) + "%";
                            cmtDiff = "<br>" + Math.Round(donorHt - Convert.ToSingle(rs["Height"]),2);
                        }
                        bmi = Math.Round(Convert.ToSingle(rs["Weight"])/Convert.ToSingle(rs["Height"])/Convert.ToSingle(rs["Height"])*10000,2);
                    }
                    weight = Math.Round(Convert.ToSingle(rs["Weight"]),2);
                }
                htm = htm + "<tr valign=top><td align=center>"+pat+"</td><td align=center>" + rs["PatientName"];
                if ((DateTime)rs["FlagStart"] <= nowDt && (DateTime)rs["FlagEnd"] >= nowDt)
                {
                    if (rs["Flag"].ToString().ToUpper() == "NAME ALERT") htm = htm + "<br><font color=red><b>NAME ALERT</b></font>";
                    else if (rs["Flag"].ToString().ToUpper() == "ALT LIST") htm = htm + "<br><font color=red><b>Alt List</b></font>";
                    else if (rs["Flag"].ToString().ToUpper() == "FONTAN") htm = htm + "<br><font color=red><b>FONTAN</b></font>";
                }
                htm = htm + "<br><a target=_blank href="+maxUrl+"/heart/default.aspx?tab=pretx&page=vbs/heart/pre-tx/unosActiv.asp&Referral=" + rs["ReferralID"] + "&ID=" + patientId + "&MRN=" + MRN + ">" + MRN + "</a><br>" + rs["age"];
                if (unit.Length > 0) htm = htm + "<br>" + unit;
                htm = htm + "<br>" + rs["Name"] + "</td><td nowrap>" + UNOSStatus + "<br>" + rs["Organ"] + "<br>ABO: " + rs["ABO"];
                if (rs["VAD30Day"].ToString().Length > 0) htm = htm + "<br>VAD: " + rs["VAD30Day"];
                if (rs["ExpandTrail"].ToString().Length > 0)
                {
                    if ((String)rs["ExpandTrail"] == "Yes" || (String)rs["ExpandTrail"] == "No") htm = htm + "<br><font color=red><b>Expand Trial: " + rs["ExpandTrail"] + "</b></font>";
                    else htm = htm + "<br>Expand Trial: " + rs["ExpandTrail"];
                }
                if (rs["HepConsent"].ToString().Length > 0) htm = htm + "<br>1st Hep C Consent: " + rs["HepConsent"];
                htm = htm + "</td><td align=center nowrap>";
                if (rs["MechSptDevice"].ToString().Length > 0) htm = htm + rs["MechSptDevice"] + "<br>" + function.trimTime(rs["ImplantDate"].ToString());
                if (rs["InotropicSupport"].ToString().Length > 0) htm = htm + "<br>" + rs["InotropicSupport"];
                htm = htm + "</td><td align=center>" + weight + pctDiff + "</td><td align=center>" + rs["Height"] + cmtDiff + "</td><td align=center>" + bmi + "</td>" +
                "<td align=center nowrap>";
                if (rs["MechSptDevice"].ToString().IndexOf("TAH") < 0) htm = htm + RHC + "<br>" + Echo;
                htm = htm + "&nbsp;</td><td>" + XMatch + "<br>" + PRA + "<br>" + C1qDesc;
                if (uag.Length > 0) htm = htm + "<table border=1 CELLPADDING=1 CELLSPACING=0 style='font:8pt Arial'>" + uag + "</table>";
                htm = htm + "</td><td>" + rs["WaitListComment"].ToString().Replace("\n","<br>") + "</td><td>Dx: ";
                if (rs["PrimDx"].ToString() == "Other-Specify") htm = htm + rs["PrimDxSpecify"];
                else htm = htm + rs["PrimDx"] + " " + rs["PrimDxSpecify"];
                if (rs["PrevCardiacSurg"].ToString() == "Yes")
                {
                    pCardSurg = "Prior Card Surg: ";
                    if ((bool)rs["PrevCABG"]) pCardSurg = pCardSurg + "CABG, ";
                    if ((bool)rs["PrevValveRep"]) pCardSurg = pCardSurg + "Valve, ";
                    if ((bool)rs["PrevCongenital"]) pCardSurg = pCardSurg + "Congenital, ";
                    if ((bool)rs["PrevLVentRemodel"]) pCardSurg = pCardSurg + "LVent, ";
                    if (rs["PrevCardiacSurgSpec"].ToString().Length > 0) pCardSurg = pCardSurg + rs["PrevCardiacSurgSpec"] + ", ";
                }
                if (pCardSurg.Length > 0) htm = htm + "<br>" + pCardSurg.Substring(0,pCardSurg.Length-2);
                if (rs["PrevOtherSurg"].ToString() == "Yes" && rs["PrevOtherSurgDetail"].ToString().Length > 0) htm = htm + "<br>Prior Other Surg: " + rs["PrevOtherSurgDetail"];
                if (rs["PrevSternotomies"].ToString().Length > 0) htm = htm + "<br>Sternotomies: " + rs["PrevSternotomies"];
                sql1 = new SqlCommand("SELECT * FROM HeartCE" +
                " WHERE PatientID = " + patientId +
                " AND Event in ('UWM R CAR TYPE','UWM R CAR MANUFACTURER','UWM R CAR MODEL','UWM R CAR PACEMAKER DEPENDENT')" +
                " ORDER BY Replace(Event,'UWM R CAR PACEMAKER DEPENDENT','a') desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    eventType = (String)rs1["Event"];
                    eventVal = (String)rs1["EventVal"];
                    if (eventType == "UWM R CAR TYPE") htm = htm + "<br>CIED Type: " + eventVal;
                    else if (eventType == "UWM R CAR MANUFACTURER") htm = htm + "<br>CIED Manufacturer: " + eventVal;
                    else if (eventType == "UWM R CAR MODEL") htm = htm + "<br>CIED Model: " + eventVal;
                    else if (eventType == "UWM R CAR PACEMAKER DEPENDENT") htm = htm + "<br>CIED Pacemaker Dependent: " + eventVal;
                }
                rs1.Close();
                htm = htm + "</td><td>" + rs["City"] + ", " + rs["State"] + "<br>";
                cnt = 0;
                sql1 = new SqlCommand("SELECT * FROM EmergencyContacts WHERE PatientID = " + patientId + " ORDER BY PriorityNumber",conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    if (cnt > 0) htm = htm + "<br>";
                    htm = htm + rs1["LastName"]+", "+rs1["FirstName"];
                    if (rs1["HomePhone"].ToString().Length > 0) htm = htm + "<br>Home:" + rs1["HomePhone"].ToString().Replace("-","");
                    if (rs1["OtherPhone"].ToString().Length > 0) htm = htm + "<br>Cell:" + rs1["OtherPhone"].ToString().Replace("-","");
                    if (rs1["WorkPhone"].ToString().Length > 0) htm = htm + "<br>Work:" + rs1["WorkPhone"].ToString().Replace("-","");
                    ++cnt;
                }
                rs1.Close();
                htm = htm + "</td></tr>";
            }
            rs.Close();
            conn_mindU.Close();
            return htm+"</table></div>";
        }
    }
}