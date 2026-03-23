<%Option Explicit%>
<%
Dim conn_max,rs,ttl
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
If rs("Gender") = "F" Then
	ttl = "Ms."
Else
	ttl = "Mr."
End If
%>
<html>
<body bgcolor=white style="font:10pt Arial">
<form action="caregiverExceptionLetter.asp?ID=<%=Request("ID")%>" method=post>
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><p/>"%>
<img src=/vbs/images/uwmed-logo.gif>
<p/><%=Date%>
<br><br><br>RE: <%=rs("FirstName")%>&nbsp;<%=rs("LastName")%> (U<%=Replace(rs("HospitalNum"),"-","")%>)
<br><br><br><b>VISITOR EXCEPTION LETTER</b>
<p/>To UW Medicine Screening and Security Staff,
<p/><%=ttl%>&nbsp;<%=rs("LastName")%> is a lung transplant patient and is REQUIRED to have more than one caregiver in attendance for selected UW Medicine appointments. Accordingly, <%=ttl%>&nbsp;<%=rs("LastName")%> will have
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<input type=text name=cgs size=3 style='font:10pt Arial'>"
Else
	Response.Write Request("cgs")
End If%>
 caregivers attending lung transplant-related appointments.  As such, after being cleared by the standard screening process for infection symptoms, this patient and their caregivers are allowed to attend appointments at UWMC.
<p/>If you need any additional information or need to speak with our team, please contact the UW Medicine Lung Transplant Program at <b>206-598-5668 or 598-5277</b>. Or you can page the Lung Transplant Pulmonologist at 598-6190.
<p/>Thank you,
<br><img src="../images/Lease Signature.jpg">
<br>Erika D. Lease, MD
<br>Medical Director Lung Transplant Program
</form></body></html>
<%
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>