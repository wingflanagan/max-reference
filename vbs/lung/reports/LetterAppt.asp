<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,conn_mind,rs,rsm,pftDt

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set conn_mind = Server.CreateObject("ADODB.Connection")
conn_mind.Open Session("conn_mind")

Set rs = conn_max.Execute("SELECT a.ApptDate,d.*" & _
" FROM LungAppt a,PatientDemographic d" & _
" WHERE a.ApptID = " & Request("apptId") & _
" AND a.PatientID = d.PatientID")

Set rsm = conn_mind.Execute("SELECT a.appt_start_dttm" & _
" FROM appt_sch a,dd_code d" & _
" WHERE a.pat_no = 'U" & Replace(rs("HospitalNum"),"-","") & "'" & _
" AND a.appt_poc = d.code_value" & _
" AND d.attr_name = 'CAD-PV1-3.1'" & _
" AND d.code_descr = 'UW Medicine PULMONARY DIAG SERV'" & _
" AND convert(date,a.appt_start_dttm) = convert(date,'" & rs("ApptDate") & "')" & _
" AND a.rev_status = 'A'" & _
" AND a.appt_status = 'SCH'")
If Not rsm.EOF Then pftDt = rsm(0)
rsm.Close
Set rsm = Nothing
conn_mind.Close
Set conn_mind = Nothing
%>
<form action="LetterAppt.asp?apptId=<%=Request("apptId")%>" method=post>
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><br>"%>
<table style="font:10pt Arial" cellpadding=0 cellspacing=0>
<tr><td align=center width=670>&nbsp;<br>Patient Appointment Reminder
<br>University of Washington Medical Center
<br>1959 NE Pacific Street, Box 356174, Seattle, WA 98195</td></tr>
</table><br>
<%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>
<br><%=rs("Address")%>
<%If Len(rs("Address2")) > 0 Then Response.Write "<br>"&rs("Address2")%>
<br><%=rs("City")%>, <%=rs("State")%>&nbsp;<%=rs("Zip")%><br>&nbsp;
<br>If for any reason you are unable to keep an appointment, please <b>call us at least 24 hours before</b> the appointment time at <b>206-598-5668</b>. Thank you!
<p/><li>Lab Draw ("timed" blood draw) - Outpatient Lab, 3rd Floor
<li>Chest X-ray - Radiology, 2nd Floor, Pacific Tower
<li>Pulmonary Function Test (PFT/ Spirometry) has been scheduled for <b><%=FormatDateTime(pftDt,1)%>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "&nbsp;&nbsp;<input type=text name=pftTime size=7 value='"
	If Len(pftDt) > 0 Then
		Response.Write Replace(FormatDateTime(pftDt,3),":00 "," ") & "'>"
	Else
		Response.Write "Not Found'>"
	End If
Else
	Response.Write "&nbsp;&nbsp;"&Request("pftTime")&"</b></font>"
End If
Response.Write "</b> - PFT lab, 5th floor, Pacific Tower"
%>
<li>UW Medicine Post Lung Tx appointment scheduled for <b><%=FormatDateTime(rs("ApptDate"),1)%>&nbsp;&nbsp;<%=Replace(FormatDateTime(rs("ApptDate"),3),":00 "," ")%></b> - Medical Specialties Clinic, 3rd Floor
<p/><b><u>Blood Draw</u></b>
<p/><img width=10 src=/vbs/images/checkmark.jpg>&nbsp;&nbsp;Your lab work should be completed first - <i>timing is important for the test results to be accurate</i>:
<p/><li><b>11-12 hours after taking your evening dose of your immunosuppressant medication (tacrolimus, cyclosporine, etc.)</b>
<p/><img width=10 src=/vbs/images/checkmark.jpg>&nbsp;&nbsp;<b>DO NOT TAKE YOUR MEDICATIONS before you have your blood drawn:</b>
<p/><li>If necessary, you can take your pain medications.
<p/>Remember to bring your morning medications to take <b>AFTER</b> your blood draw.
<p/>Bring your Patient Handbook (small spiral-bound book) with you to your clinic appointment so we can review your recent Vital Signs.
<p/>&nbsp;<p/><table cellpadding=0 cellspacing=0><tr><td align=center width=670><img width=20% src=/vbs/images/uwmed-logo.gif></td></tr></table>
<%
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</form>
</body>
</html>