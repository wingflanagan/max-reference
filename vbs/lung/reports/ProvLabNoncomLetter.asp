<%
Dim conn_max,rsPat,rsPrv
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
Set rsPrv = conn_max.Execute("SELECT * FROM Physicians WHERE PhysicianID = " & Request("PID"))
%>
<html><body bgcolor=white>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial"><tr><td width=450></td><td align=center>
<img src=../images/UWPhysicians.jpg>
LUNG TRANSPLANT PROGRAM
<br>1959 NE Pacific Street
<br>Box 356175
<br>Seattle, WA 98195
</td></tr></table>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial"><tr><td>
Date: <%=Date%>
<p><%=rsPrv("FName")%>&nbsp;<%=rsPrv("LName")%>,&nbsp;<%=rsPrv("Prefixe")%>
<br><%=rsPrv("Address1")%>
<%If Len(rsPrv("Address2")) > 0 Then Response.Write "<br>"&rsPrv("Address2")%>
<br><%=rsPrv("City")%>,&nbsp;<%=rsPrv("State")%>&nbsp;<%=rsPrv("Zip")%>
<p>Dear Dr. <%=rsPrv("LName")%>:
<p>We are writing to inform you that our mutual patient, <%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%>, has failed to present for routine post-lung transplant labs for an extended period of time.  As you know, close monitoring of anti-rejection drug levels is crucial not only to ensure therapeutic doses to prevent rejection but also to monitor for supratherapeutic levels and adverse effects that may lead to acute kidney failure, seizures, cardiovascular events, and/or many other complications.  We have made multiple attempts to contact the patient using the contact information below and have received no response.  If available, we have also attempted to contact any known family members or caregivers.
<p>As part of our procedure, we have now sent the patient a certified letter (see attached) informing them if they do not present for labs within 2 weeks of receipt of the letter, we may consider placing their transplant medications on hold at their pharmacy until labs are obtained.  While we understand the consequences of withholding anti-rejection medications in a transplant patient, we also feel strongly that we cannot continue to prescribe a medication that can be severely toxic leading to organ failure and/or death without the ability to monitor labs and/or symptoms.
<p>If you have additional information that may be helpful, such as new contact information or an illness that would prevent the patient from obtaining labs, we would greatly appreciate if you or your staff would contact our office at the phone number or email address listed below.  In addition, if you have also not had contact with the patient for an extended period of time, this information would be helpful so we can continue our efforts to locate the patient.
<p>Patient Contact Information:
<br><%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%>
<br><%=rsPat("Address")%>
<%If Len(rsPat("Address2")) > 0 Then Response.Write "<br>"&rsPat("Address2")%>
<br><%=rsPat("City")%>,&nbsp;<%=rsPat("State")%>&nbsp;<%=rsPat("Zip")%>
<%If Len(rsPat("HomePhone")) > 0 Then Response.Write "<br>Home "&rsPat("HomePhone")%>
<%If Len(rsPat("CellPhone")) > 0 Then Response.Write "<br>Cell "&rsPat("CellPhone")%>
<%If Len(rsPat("WorkPhone")) > 0 Then Response.Write "<br>Work "&rsPat("WorkPhone")%>
<p>Please do not hesitate to contact us with any questions, issues, or concerns.  Thank you very much for your time,
<p><img src="../images/Lease Signature.jpg">
<br>Erika D. Lease, MD
<br>Medical Director, Lung Transplant Program
<br>University of Washington Medical Center
<br>(206) 596-5668
<br>(206) 598-3856 (fax)
<br>uwlungtx@uw.edu
</td></tr></table></body></html>
<%
rsPat.Close
Set rsPat = Nothing
rsPrv.Close
Set rsPrv = Nothing
conn_max.Close
Set conn_max = Nothing
%>