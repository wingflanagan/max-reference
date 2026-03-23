<%Option Explicit%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><b><font face=arial size=3>UW Medicine Lung Transplant Program
<br><font size=2>Post-Tx Hep C Antibody Donor POS List
</font></font></b></p>
<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>
<TR bgcolor=lightyellow valign=bottom><TD><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Tx Date</TD><TD ALIGN=CENTER><B>High Risk</TD><TD ALIGN=CENTER><B>Hep C NAT</TD></TR>
<%
Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT distinct Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,t.*" & _
" FROM PatientDemographic d,LungTransplants t" & _
" WHERE d.LungPatient = 1" & _
" AND d.LastName not like 'zz%'" & _
" AND d.PatientID = t.PatientID" & _
" AND t.LHCV = 'POS'" & _
" ORDER BY t.TxDate desc")
Do Until rs.EOF
	Response.Write "<TR><TD>" & rs("Name") & "</TD>" & _
	"<TD><a target=_blank href="&Session("max2Url")&"lung/default.aspx?tab=tx&page=vbs/lung/transplant/donor.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD>" & _
    "<TD ALIGN=CENTER>" & rs("TxDate") & "</TD>" & _
    "<TD ALIGN=CENTER>" & rs("LHighRiskDonorViral") & "</TD>" & _
    "<TD ALIGN=CENTER>" & rs("LHCVN") & "</TD></TR>"
  rs.MoveNext
Loop
rs.Close
conn_max.Close
Response.Write "</TABLE></HTML>"
%>