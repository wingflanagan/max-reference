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
//using Accord.Statistics;
//using Accord.Statistics.Distributions.Univariate;
//using Extreme.Statistics.Distributions.Distributions;
//using MathNet.Numerics.Distributions;




namespace TxEpic.max.rpt
{
    public partial class SRTRProjectRpt : System.Web.UI.Page
    {
        public int prd { get; set; }
        public int year { get; set; }
        public string name { get; set; }
        public int target { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            String organ = Request["organ"], conn_maxStr = (String)Session["conn_max"], wuTable = Request["wuTable"], htm, prdType = "", mySql = "", rptBegDt = "", oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor, max1Url = (String)Session["max1Url"];
            int begMth, rptYear, rptPrd = 0, decTx = 0, livTx = 0, decO = 0, livO = 0;
            double decE = 0, livE = 0, totalO = 0, totalE = 0, prob = 0;
            DateTime rptEndDt;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();

            
           
            function.LogAccess((String)Session["user_id"], "kpl", Request.ServerVariables["PATH_INFO"], null, null, conn_maxStr);

            htm = "<HTML><BODY BGCOLOR=WHITE><CENTER><HEAD><TITLE>MAX " + organ + " SRTR Projections</TITLE></HEAD>\n" +
            "<DIV style='font:10pt Arial'><FONT SIZE=+1><B>UWMC " + organ + " Transplantation<br>SRTR Projections Data</B></FONT></DIV></CENTER><BR>\n";

            htm = htm + "<BR><BR><B><I>DEFINITION</I></B><BR>\n";
            htm = htm + "Number of Transplants: The number of transplants performed during the 2.5-year evaluation period.";
            htm = htm + "<BR>Observed (O): The actual number of graft failures or patient deaths observed at your program.";
            htm = htm + "<BR>Expected (E): The expected number of graft failures or patient deaths based on the mix of patients at your program.";

            htm = htm + "<BR><BR><B><I>CMS CRITERIA</I></B><BR>\n";
            htm = htm + "A. O - E > 3 (More than 3 more graft failures or patient deaths than expected)";
            htm = htm + "<BR>B. O / E > 1.85 (More than 85% more graft failures or patient deaths than expected)";
            htm = htm + "<BR>C. One-sided P Value < 0.05 (There is less than a 5% chance that the elevated graft failures or deaths are due to random chance)";
            htm = htm + "<BR><FONT COLOR=RED>Flagged if A, B, and C are true</FONT>";

            htm = htm + "<BR><BR><B><I>MPSC CRITERIA</I></B><BR>\n";
            htm = htm + "A. (Probability HR > 1.20) > 75% (The probability that the program's hazard ratio is greater than 1.20 is more than 75%)";
            htm = htm + "<BR>B. (Probability HR > 2.50) > 10% (The probability that the program's hazard ratio is greater than 2.50 is more than 10%)";
            htm = htm + "<BR><FONT COLOR=RED>Flagged if A or B is true</FONT>";
            htm = htm + "<BR>For small volume programs (<10 transplants in the 2.5-year period):";
            htm = htm + "<BR>A. At least 1 graft failure or death observed during the period.";
            htm = htm + "<BR><FONT COLOR=RED>Flagged if A is true</FONT>";

            htm = htm + "<BR><BR><CENTER><DIV style='font:10pt Arial'><FONT SIZE=+1><B>1-Year Graft Survival</B></FONT><BR>Evaluation Period: 7/1/2015 - 12/31/2017</DIV></CENTER>\n";

            htm = htm + "<BR><BR><FONT SIZE=+0><B>Liver Deceased Donor Adult</B></FONT>\n";

            htm = htm + "<form target=report2 action=" + max1Url + "vbs/reports/listSRTRLiverDD1YGSExpected.asp method=post><input type=submit value='List Patients Included'>";
            sql = new SqlCommand("SELECT cntGF=count([Graft Failure Date]),cntTx=count([Transplant Date]),exp=sum(Expected) FROM max_adm.SRTRLiverDD1YGSExpected ", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                        decTx = (int)rs["cntTx"];
                        decO = (int)rs["cntGF"];
                        decE = (double)rs["exp"];
                        htm = htm + "<BR>Number of Tx: " + rs["cntTx"] ;
                        htm = htm + "<BR>Obversed (O): " + rs["cntGF"];
                        htm = htm + "<BR>Expected (E): " + Math.Round((double)rs["exp"],2);
                 }
               rs.Close();
               htm = htm + "<BR><B><I><FONT COLOR=GREEN>CMS CRITERIA</FONT></I></B>\n";

               htm = htm + "<BR>O - E: " + Math.Round((decO - decE), 2);
               htm = htm + "<BR>O / E: " + Math.Round((decO / decE),2);
               if (decO == 0)
               {
                   htm = htm + "<BR>One-Sided P Value: 1";
               }
               else
               {
                   prob = Math.Exp(-(decE));
                   for (int i = 1; i <= (decO - 1); i++)
                   {
                       prob = prob + (Math.Exp(-(decE)) * Math.Pow(decE, i)) / Fact(i);
                   }

                   htm = htm + "<BR>One-Sided P Value: " + Math.Round((1 - prob), 3);

               }

               htm = htm + "<BR><B><I><FONT COLOR=GREEN>MPSC CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>Mean Hazard Ratio (HR): " + Math.Round(((decO + 2) / (decE + 2)), 2);
               htm = htm + "<BR>Probability HR > 1.20: 0.62%";
               htm = htm + "<BR>Probability HR > 2.50: 0.00%";

               htm = htm + "</form>";
               htm = htm + "<FONT SIZE=+0><B>Liver Living Donor Adult</B></FONT>\n";

               htm = htm + "<form target=report2 action=" + max1Url + "vbs/reports/listSRTRLiverLD1YGSExpected.asp method=post><input type=submit value='List Patients Included'>";
               sql = new SqlCommand("SELECT cntGF=count([Graft Failure Date]),cntTx=count([Transplant Date]),exp=sum(Expected) FROM max_adm.SRTRLiverLD1YGSExpected ", conn_max);
               rs = sql.ExecuteReader();
               if (rs.Read())
               {
                   livTx = (int)rs["cntTx"];
                   livO = (int)rs["cntGF"];
                   livE = (double)rs["exp"];
                   htm = htm + "<BR>Number of Tx: " + rs["cntTx"];
                   htm = htm + "<BR>Obversed (O): " + rs["cntGF"];
                   htm = htm + "<BR>Expected (E): " + Math.Round(livE, 2);
               }
               rs.Close();
               htm = htm + "<BR><B><I><FONT COLOR=GREEN>CMS CRITERIA</FONT></I></B>\n";

               htm = htm + "<BR>O - E: " + Math.Round((livO - livE), 2);
               htm = htm + "<BR>O / E: " + Math.Round((livO / livE),2);
               if (livO == 0)
               {
                   htm = htm + "<BR>One-Sided P Value: 1";
               }
               else
               {
                   prob = Math.Exp(-(livE));
                   for (int i = 1; i <= (livO - 1); i++)
                   {
                       prob = prob + (Math.Exp(-(livE)) * Math.Pow(livE, i)) / Fact(i);
                   }

                   htm = htm + "<BR>One-Sided P Value: " + Math.Round((1 - prob), 3);

               }

               htm = htm + "<BR><B><I><FONT COLOR=RED>MPSC CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>Mean Hazard Ratio (HR): " + Math.Round(((livO + 2) / (livE + 2)), 2);
               

               htm = htm + "</form>";
               htm = htm + "<FONT SIZE=+0><B>Liver All Adult</B></FONT>\n";
               
                   totalO = decO + livO;
                   totalE = decE + livE;
                   //var dist = new PoissonDistribution(totalE);
                   htm = htm + "<BR>Number of Tx: " + (decTx + livTx);
                   htm = htm + "<BR>Obversed (O): " + totalO;
                   htm = htm + "<BR>Expected (E): " + Math.Round(totalE, 2);

               htm = htm + "<BR><B><I><FONT COLOR=GREEN>CMS CRITERIA</FONT></I></B>\n";
                            
               htm = htm + "<BR>O - E: " + Math.Round((totalO - totalE), 2);
               htm = htm + "<BR>O / E: " + Math.Round((totalO / totalE),2);
               if (livO == 0)
               {
                   htm = htm + "<BR>One-Sided P Value: 1";
               }
               else
               {
                   prob = Math.Exp(-(totalE));
                   for (int i = 1; i <= (totalO - 1); i++)
                   {
                       prob = prob + (Math.Exp(-(totalE)) * Math.Pow(totalE, i)) / Fact(i);
                   }
                  
                   htm = htm + "<BR>One-Sided P Value: " + Math.Round((1 - prob),3);
                   
               }
               htm = htm + "<BR><B><I><FONT COLOR=GREEN>MPSC CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>Mean Hazard Ratio (HR): " + Math.Round(((totalO + 2) / (totalE + 2)), 2);
               htm = htm + "<BR>Probability HR > 1.20: 1.08%";
               htm = htm + "<BR>Probability HR > 2.50: 0.00%";

               htm = htm + "<BR><BR><CENTER><DIV style='font:10pt Arial'><FONT SIZE=+1><B>1-Year Patient Survival</B></FONT><BR>Evaluation Period: 7/1/2015 - 12/31/2017</DIV></CENTER>\n";


              htm = htm + "<BR><BR><FONT SIZE=+0><B>Liver Deceased Donor Adult</B></FONT>\n";
              htm = htm + "<form target=report2 action=" + max1Url + "vbs/reports/listSRTRLiverDD1YPSExpected.asp method=post><input type=submit value='List Patients Included'>";
             

               sql = new SqlCommand("SELECT cnt=count([Death Date]),cntTx=count([Transplant Date]),exp=sum(Expected) FROM max_adm.SRTRLiverDD1YPSExpected ", conn_max);
               rs = sql.ExecuteReader();
               if (rs.Read())
               {
                   decTx = (int)rs["cntTx"];
                   decO = (int)rs["cnt"];
                   decE = (double)rs["exp"];
                   htm = htm + "<BR>Number of Tx: " + rs["cntTx"];
                   htm = htm + "<BR>Obversed (O): " + rs["cnt"];
                   htm = htm + "<BR>Expected (E): " + Math.Round((double)rs["exp"], 2);
               }
               rs.Close();

               htm = htm + "<BR><B><I><FONT COLOR=GREEN>CMS CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>O - E: " + Math.Round((decO - decE), 2);
               htm = htm + "<BR>O / E: " + Math.Round((decO / decE),2);
               if (decO == 0)
               {
                   htm = htm + "<BR>One-Sided P Value: 1";
               }
               else
               {
                   prob = Math.Exp(-(decE));
                   for (int i = 1; i <= (decO - 1); i++)
                   {
                       prob = prob + (Math.Exp(-(decE)) * Math.Pow(decE, i)) / Fact(i);
                   }

                   htm = htm + "<BR>One-Sided P Value: " + Math.Round((1 - prob), 3);

               }
               htm = htm + "<BR><B><I><FONT COLOR=GREEN>MPSC CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>Mean Hazard Ratio (HR): " + Math.Round(((decO + 2) / (decE + 2)), 2);
               htm = htm + "<BR>Probability HR > 1.20: 0.12%";
               htm = htm + "<BR>Probability HR > 2.50: 0.00%";

               htm = htm + "</form>";
               htm = htm + "<FONT SIZE=+0><B>Liver Living Donor Adult</B></FONT>\n";

               htm = htm + "<form target=report2 action=" + max1Url + "vbs/reports/listSRTRLiverLD1YPSExpected.asp method=post><input type=submit value='List Patients Included'>";
               
               sql = new SqlCommand("SELECT cnt=count([Death Date]),cntTx=count([Transplant Date]),exp=sum(Expected) FROM max_adm.SRTRLiverLD1YPSExpected ", conn_max);
               rs = sql.ExecuteReader();
               if (rs.Read())
               {
                   livTx = (int)rs["cntTx"];
                   livO = (int)rs["cnt"];
                   livE = (double)rs["exp"];
                   htm = htm + "<BR>Number of Tx: " + rs["cntTx"];
                   htm = htm + "<BR>Obversed (O): " + rs["cnt"];
                   htm = htm + "<BR>Expected (E): " + Math.Round((double)rs["exp"], 2);
               }
               rs.Close();

               htm = htm + "<BR><B><I><FONT COLOR=GREEN>CMS CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>O - E: " + Math.Round((livO - livE), 2);
               htm = htm + "<BR>O / E: " + Math.Round((livO / livE),2);
               if (livO == 0)
               {
                   htm = htm + "<BR>One-Sided P Value: 1";
               }
               else
               {
                   prob = Math.Exp(-(livE));
                   for (int i = 1; i <= (livO - 1); i++)
                   {
                       prob = prob + (Math.Exp(-(livE)) * Math.Pow(livE, i)) / Fact(i);
                   }

                   htm = htm + "<BR>One-Sided P Value: " + Math.Round((1 - prob), 3);

               }
               htm = htm + "<BR><B><I><FONT COLOR=GREEN>MPSC CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>Mean Hazard Ratio (HR): " + Math.Round(((livO + 2) / (livE + 2)), 2);
               

               htm = htm + "</form>";
               htm = htm + "<FONT SIZE=+0><B>Liver All Adult</B></FONT>\n";

               totalO = decO + livO;
               totalE = decE + livE;
               htm = htm + "<BR>Number of Tx: " + (decTx + livTx);
               htm = htm + "<BR>Obversed (O): " + (decO + livO);
               htm = htm + "<BR>Expected (E): " + Math.Round((decE + livE), 2);

               htm = htm + "<BR><B><I><FONT COLOR=GREEN>CMS CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>O - E: " + Math.Round((totalO - totalE), 2);
               htm = htm + "<BR>O / E: " + Math.Round((totalO / totalE),2);

               if (totalO == 0)
               {
                   htm = htm + "<BR>One-Sided P Value: 1";
               }
               else
               {
                   prob = Math.Exp(-(totalE));
                   for (int i = 1; i <= (totalO - 1); i++)
                   {
                       prob = prob + (Math.Exp(-(totalE)) * Math.Pow(totalE, i)) / Fact(i);
                   }

                   htm = htm + "<BR>One-Sided P Value: " + Math.Round((1 - prob), 3);

               }
               htm = htm + "<BR><B><I><FONT COLOR=GREEN>MPSC CRITERIA</FONT></I></B>\n";
               htm = htm + "<BR>Mean Hazard Ratio (HR): " + Math.Round(((totalO + 2) / (totalE + 2)), 2);
               htm = htm + "<BR>Probability HR > 1.20: 0.11%";
               htm = htm + "<BR>Probability HR > 2.50: 0.00%";

            htm = htm + "</HTML>\n";
            Response.Write(htm);
            conn_max.Close();
        }
        protected long Fact(long n)
        {
            if (n == 0) return 1;
            return n * Fact(n - 1);
        }
    }
}