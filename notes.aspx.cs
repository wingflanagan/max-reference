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

namespace TxEpic.max
{
    public partial class notes : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = Request["MRN"].Replace("-",""),mySql,svcDt,prov,user,authen;
            int cnt = 0;

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<CENTER><HEAD><TITLE>MAX Notes</TITLE></HEAD>\n" +
            "<BR><B>Transplant Services Notes for " + MRN + "</B><BR>\n" +
            "<a href=https://"+Session["msc"]+".mcis.washington.edu/mindscape/java/mscape.htm?page=transcript/transcripts.jsp&personMRN="+MRN+"&hospCode=U target=_blank>View All Notes</a><P/>\n" +
            "<TABLE class=list><TR>\n" +
            "<TD class=listHdr>Service Date</TD>" +
            "<TD class=listHdr>Note Type</TD>" +
            "<TD class=listHdr>Authenticator</TD></TR>\n");

            SqlConnection conn_mind = new SqlConnection();
            conn_mind.ConnectionString = (string)Session["conn_mindU"];
            conn_mind.Open();

            mySql = "select d.sv_doc_seq,d.activity_dttm,dd.code_descr,prov=isnull(p.lname,'')+', '+isnull(p.fname,'')+' '+isnull(p.mname,''),usr=trim(isnull(u.lname,''))+', '+trim(isnull(u.fname,''))" +
                " from sv_doc d" +
                " left join provider_master p on d.prov_cd_origin = p.prov_cd" +
                " left join users u on d.net_sec = u.user_id," +
                " dd_code dd" +
                " where d.pat_no = '" + MRN + "'" +
                " and d.trans_code in ('Transplant Services','Hypertension Clinic')" +
                " and d.rev_status = '2'" +
                " and d.activity_dttm != ''" +
                " and d.doc_type = dd.code_value" +
                " and dd.attr_name = 'rep_type'" +
                " order by d.activity_dttm desc,d.add_dttm desc";
            SqlCommand sql = new SqlCommand(mySql, conn_mind);
            SqlDataReader rs = sql.ExecuteReader();
            while (rs.Read())
            {
                svcDt = rs["activity_dttm"].ToString();
                prov = (String)rs["prov"];
                user = (String)rs["usr"];
                if (prov.Trim() != ",") authen = prov;
                else if (user.Trim() != ",") authen = user;
                else authen = "unavailable";
                Response.Write("<TR><TD class=list>" + svcDt.Substring(0,svcDt.IndexOf(" ")) + "</TD><TD class=list><A HREF=noteView.aspx?MRN=" + MRN + "&sv_doc_seq=" + rs["sv_doc_seq"] + " target=_blank>" + rs["code_descr"] + "</A></TD><TD class=list>" + authen + "</TD></TR>");
                ++cnt;
            }
            rs.Close();
            conn_mind.Close();
            if (cnt == 0) Response.Write("<TR><TD class=list colspan=3 align=center>No Notes Found</TD></TR>\n");
            Response.Write("</TABLE></CENTER>\n");
        }
    }
}