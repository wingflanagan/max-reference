<%Option Explicit%>
<%
Dim conn_max,rs
Set conn_max = CreateObject("ADODB.Connection")
conn_max.Open Session("conn_max")

Response.Write "<HTML><BODY BGCOLOR=WHITE style='font:10pt Arial'><P><FONT SIZE=+1>Lung Transplant DCD Donors</FONT></P>" & _
"<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'><TR bgcolor=lightyellow><TD><B>Name</TD><TD><B>MRN</TD><TD ALIGN=CENTER><B>Tx</TD></TR>"

Set rs = conn_max.Execute("SELECT distinct Name=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,t.ReferralID,t.TxID,t.TxDate" & _
" FROM PatientDemographic d,LungTransplants t" & _
" WHERE d.LungPatient = 1" & _
" AND d.PatientID = t.PatientID" & _
" AND t.TxDate = (SELECT MAX(t1.TxDate) FROM LungTransplants t1 WHERE t.PatientID = t1.PatientID)" & _
" AND t.DCD = 1" & _
" ORDER BY Name")
Do Until rs.EOF
  Response.Write "<TR><TD>" & trim(rs("Name")) & "</TD><TD><a target=_blank href="&Session("max2Url")&"lung/default.aspx?tab=tx&page=vbs/lung/transplant/donor.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & rs("MRN") & ">" & rs("MRN") & "</a></TD><TD>" & rs("TxDate") & "</TD></TR>"
  rs.MoveNext
Loop
rs.Close
conn_max.Close
Response.Write "</TABLE></BODY></HTML>"
%>