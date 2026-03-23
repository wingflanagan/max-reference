<%Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white style='font:10pt Arial'>
<center>
<%
LogAccess "lung",""
Dim conn_max,conn_mind,rs,rs1,sql,presSql,listSql,MRN,cnt,appt,oddColor,evnColor,bgColor
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")
presSql = " LEFT JOIN LungCommitteeConf c ON p.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM LungCommitteeConf c1 WHERE c.ReferralID = c1.ReferralID)"
listSql = " LEFT JOIN max_adm.qLungFirstListed f ON p.ReferralID = f.ReferralID"
If Request("rpt") = "Referred" Then
	sql = " AND year(w.ReferralDate) between " & Request("yearBeg") & " and " & Request("yearEnd")
ElseIf Request("rpt") = "Presented" Then
    presSql = " INNER JOIN LungCommitteeConf c ON p.ReferralID = c.ReferralID AND c.Committee = (SELECT MAX(c1.Committee) FROM LungCommitteeConf c1 WHERE c.ReferralID = c1.ReferralID AND year(c1.Committee) between " & Request("yearBeg") & " and " & Request("yearEnd") & ")"
Else
	listSql = " INNER JOIN max_adm.qLungFirstListed f ON p.ReferralID = f.ReferralID AND year(f.FirstListed) between " & Request("yearBeg") & " and " & Request("yearEnd")
End If
If Len(Request("primDx")) > 0 Then sql = sql & " AND p.PrimDx in ('" & Replace(Request("primDx"),", ","','") & "')"
%>
<p><b><%=Request("patientType")%> Lung Tx <%=Request("rpt")%> from 1/1/<%=Request("yearBeg")%> to 12/31/<%=Request("yearEnd")%><br>
Names from <%=Request("nameBeg")%> to <%=Request("nameEnd")%>
<%If Len(Request("primDx")) > 0 Then Response.Write "<br>Dx: "&Request("primDx")%>
</b></font>
<%If Request("ex") <> 1 Then Response.Write "<br><a href='PatWorkflow.asp?ex=1&rpt="&Request("rpt")&"&yearBeg="&Request("yearBeg")&"&yearEnd="&Request("yearEnd")&"&nameBeg="&Request("nameBeg")&"&nameEnd="&Request("nameEnd")&"&primDx="&Request("primDx")&"&txp="&Request("txp")&"&sortBy="&Request("sortBy")&"'><font size=1 color=blue>Export to Excel</font></a>"%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:9pt Arial'>
<TR bgcolor=lightyellow valign=bottom><TD align=center><B>#</TD><TD align=center><B>Name</TD><TD align=center><B>MRN</TD><TD align=center><B>Patient Status</TD><TD align=center><B>Referred</TD><TD align=center><B>Status</TD>
<TD align=center><B>Presented</TD><TD align=center><B>Listed</TD><TD align=center><B>Dx</TD><TD align=center><B>1st Tx Appt</TD></TR>
<%
Set rs = conn_max.Execute("SELECT PatName=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.LungPatientStatus,w.ReferralID,w.ReferralDate,w.Status,p.PrimDx,c.Committee,f.FirstListed" & _
" FROM PatientDemographic d" & _
",WorkupLung w" & _
",PreTxLungClinical p " & presSql & listSql & _
" WHERE d.LungPatient = 1" & _
" AND d.LastName not like 'Zz%'" & _
" AND left(d.LastName,1) between '" & Request("nameBeg") & "' and '" & Request("nameEnd") & "'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.ReferralID = p.ReferralID" & sql & _
" ORDER BY " & Request("sortBy"))
Do Until rs.EOF
    MRN = rs("MRN")
    appt = ""
    Set rs1 = conn_mind.Execute("SELECT TOP 1 s.sv_dt,c.code_descr" & _
    " FROM sv s with(nolock),dd_code c with(nolock)" & _
    " WHERE s.pat_no = '" & MRN & "'" & _
    " AND s.sv_dt >= '" & rs("ReferralDate") & "'" & _
    " AND s.clinic_cd = c.code_value" & _
    " AND c.attr_name = 'CAD-PV1-3.1'" & _
    " AND c.code_descr in ('LUNG PRE TRANSPLANT','LUNG POST TRANSPLANT')" & _
    " ORDER BY s.sv_dt")
    If Not rs1.EOF Then appt = rs1(0)&": "&rs1(1)
    rs1.Close
    If Len(Request("txp")) = 0 Or (Request("txp") = "N" And Len(appt) = 0) Or (Request("txp") = "Y" And Len(appt) > 0) Then
        cnt = cnt + 1
    	Response.Write "<TR bgcolor=" & bgColor & "><TD align=center>" & cnt & "</TD>" & _
    	"<TD>" & rs("PatName") & "</TD>" & _
    	"<TD><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=pretx&page=vbs/lung/pre-tx/medHx.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&MRN=" & MRN & ">" & MRN & "</a></TD>" & _
    	"<TD>" & rs("LungPatientStatus") & "</TD>" & _
    	"<TD>" & rs("ReferralDate") & "</TD>" & _
    	"<TD>" & rs("Status") & "</TD>" & _
    	"<TD>" & rs("Committee") & "&nbsp;</TD>" & _
    	"<TD>" & rs("FirstListed") & "&nbsp;</TD>" & _
    	"<TD>" & rs("PrimDx") & "&nbsp;</TD>" & _
    	"<TD>" & appt & "&nbsp;</TD></TR>"
    	If bgColor = oddColor Then
    		bgColor = evnColor
    	Else
    		bgColor = oddColor
    	End If
    End If
    rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
conn_mind.Close
Set conn_mind = Nothing
%>
</table>
</center>
</body>
</html>