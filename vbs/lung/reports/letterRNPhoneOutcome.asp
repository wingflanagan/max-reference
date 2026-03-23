<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
Dim conn_max,rs1,rs2,hdr,htm,p1,p2,p3,p4
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs1 = conn_max.Execute("SELECT * from qPhysicians where PatientID = " & Request("ID") & " ORDER BY Referring desc,PhysicianID desc")
If rs1.EOF Then
	Response.Write "<h3>You must enter a referring provider on the Providers screen.</h3>"
	Response.End
End If
Set rs2 = conn_max.Execute("EXEC LetterLungPatient @IDReferral = " & Request("Referral"))
hdr = "<table style='font:11pt Arial' cellpadding=1 cellspacing=0>"
hdr = hdr & "<tr><td width='60%'></td><td width='40%' style='font:28pt Goudy Old Style'>UW Medicine</td></tr>"
hdr = hdr & "<tr><td></td><td><b>Department of Surgery</b></td></tr>"
hdr = hdr & "<tr><td></td><td><b>Lung Transplant Program</td></tr>"
hdr = hdr & "<tr><td></td><td>University of Washington Medical Center"
hdr = hdr & "<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195"
hdr = hdr & "<br>Phone: 206-598-5277<br>Fax: 206-598-3425</td></tr></table>"
hdr = hdr & "<p>"&FormatDateTime(Date,1)
hdr = hdr & "<br><br>"&rs1("FName")&" "&rs1("LName")&", "&rs1("Prefixe")
If Len(rs1("Address1")) > 0 Then hdr = hdr & "<br>"&rs1("Address1")
If Len(rs1("Address2")) > 0 Then hdr = hdr & "<br>"&rs1("Address2")
hdr = hdr & "<br>"&rs1("City")&", "&rs1("State")&" "&rs1("Zip")
hdr = hdr & "<br>Fax "&rs1("Fax")
hdr = hdr & "<br><br>RE: " & rs2("FirstName") & " " & rs2("LastName")
hdr = hdr & "<br>DOB: " & rs2("DOB")
hdr = hdr & "<br><br><br>Dear Dr. " & rs1("LName") & ","
If Request.Form("Action") = "Send" Then
  	saveNote "U"&Replace(rs2("HospitalNum"),"-",""),Request("note"),"TRANO^flex","Transplant Services",Date,"","","","","",""
  	Response.Write "<p><font size=+1 color=purple>Sent to ORCA</font></p>"
  	Response.Write Request("note")
  	Response.End
ElseIf Request.Form("Action") = "Print" Then
  	htm = "<html><body bgcolor=white style='font:11pt Arial'>" & hdr
	If Len(Request.Form("bodyHdr")) > 0 Then htm = htm & "<br><br>"&Request.Form("bodyHdr")
	If Len(Request.Form("RNOutcomeBMI")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeBMI")
	If Len(Request.Form("RNOutcomeBMIL")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeBMIL")
	If Len(Request.Form("RNOutcomeSmoking")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeSmoking")
	If Len(Request.Form("RNOutcomeChewing")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeChewing")
	If Len(Request.Form("RNOutcomeDeclined")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeDeclined")
	If Len(Request.Form("RNOutcomeInsurance")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeInsurance")
	If Len(Request.Form("RNOutcomeInsuranceUW")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeInsuranceUW")
	If Len(Request.Form("RNOutcomeCaregiver")) > 0 Then htm = htm & "<br><br>"&Request.Form("RNOutcomeCaregiver")
	If Len(Request.Form("bodyFtr")) > 0 Then htm = htm & "<br><br>"&Request.Form("bodyFtr")
	htm = htm & "<br><br>Sincerely,<br><br>UW Medicine Lung Transplant Team"
	If Len(Request.Form("bodyCC")) > 0 Then htm = htm & "<br><br><table cellpadding=0 cellspacing=0><tr valign=top><td width=30>CC:</td><td>"&Request.Form("bodyCC")&"</td></tr></table>"
	htm = Replace(htm,vbCrLf,"<BR>")&"</p>"
	htm = Replace(htm,Chr(34),"''")
	Response.Write htm
	htm = htm & "</body></html>"
	%>
	<html><body bgcolor=white style="font:11pt Arial">
	<p style='page-break-before: always'>
	<form action="letterRNPhoneOutcome.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>" method=post>
	<input type=hidden name=Action value=Send>
	<input type=hidden name=note value="<%=htm%>">
	<input type=submit name=btnSubmit value="Send to ORCA">
	</form></body></html>
<%Else%>
	<html><body bgcolor=white style="font:11pt Arial">
	<form action="letterRNPhoneOutcome.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>" method=post>
	<input type="hidden" name="Action" value="Print">
	<%If rs2("Gender")="F" Then
		p1 = "Ms. " & rs2("LastName")
		p2 = "She"
		p3 = "Her"
		p4 = "Her"
	Else
		p1 = "Mr. " & rs2("LastName")
		p2 = "He"
		p3 = "Him"
		p4 = "His"
	End If
	Response.Write hdr & "<br><br>"
	If rs2("RNOutcomeReach") Then%>
    	<textarea style='font:11pt Arial' rows=5 cols=120 name="bodyHdr">Thank you for referring <%=p1%> to UW Medicine as a possible lung transplant candidate.  At this time we are closing <%=lcase(p4)%> referral. Multiple attempts have been made to reach <%=lcase(p3)%>, however <%=lcase(p2)%> has not returned our phone calls.

Should <%=p1%> wish to pursue lung transplant in the future, please submit a new referral.</textarea>
    <%Else%>
    	<textarea style='font:11pt Arial' rows=3 cols=120 name="bodyHdr">Thank you for referring <%=p1%> to UW Medicine as a possible lung transplant candidate.  <%=p1%> has been contacted by the Nurse Coordinator, and has received a thorough overview of lung transplant and the evaluation process.</textarea>
	<%End If
	If rs2("RNOutcomeBMI") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=7 cols=120 name="RNOutcomeBMI">As you are aware, obesity contributes to increased morbidity and mortality for all patients, and especially patients undergoing lung transplant. Our selection criteria require that patients be at or below a BMI of 30 before they can be listed for transplant.   In order to support <%=p1%>'s weight loss efforts, please consider referring <%=lcase(p3)%> to a dietitian and providing a referral for a formal exercise or pulmonary rehabilitation program. We will be glad to schedule <%=p1%> for consultation in the Lung Transplant Clinic when a weight corresponding to a BMI of 30 has been met. Please submit a new referral for <%=lcase(p3)%> when this goal weight has been achieved. We have reviewed this plan with <%=p1%> and encouraged <%=lcase(p3)%> to follow-up with you soon.</textarea>
	<%End If
	If rs2("RNOutcomeBMIL") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=6 cols=120 name="RNOutcomeBMIL">As you are aware, malnutrition contributes to increased morbidity and mortality for all patients, and especially patients undergoing lung transplant. Our selection criteria recommend that patients have a minimum BMI of 18 before they are placed on the waiting list for lung transplant.  In order to support <%=p1%>'s weight gain efforts, please consider referring <%=lcase(p3)%> to a dietitian. We will be glad to review <%=lcase(p4)%> case again when <%=lcase(p2)%> has demonstrated a consistent trend of sustained weight gain and is near a BMI of 18.  Please submit a new referral for <%=lcase(p3)%> when this goal weight has been achieved. We have reviewed this plan with <%=p1%> and encouraged <%=lcase(p3)%> to follow up with you soon.</textarea>
	<%End If
	If rs2("RNOutcomeSmoking") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=16 cols=120 name="RNOutcomeSmoking">To be considered for transplant, patients have to be abstinent from tobacco and/or nicotine use for a minimum of 6 months.  Please schedule the following studies to document <%=p1%>'s abstinence from tobacco/nicotine:

1. Call <%=p1%> in for random urine nicotine screening. Patients should be contacted approximately monthly, but should have no more than 48 hours to submit a urine sample from the time you request it.   Failure to submit for a scheduled test, in the absence of acceptable justification, may be considered as a positive result.

2. Please order the following tests:
a. Nicotine
b. Cotinine
c. Nornicotine
d. Anabasine

3. Once <%=p1%> has documentation from 4 consecutive random monthly nicotine screens, please submit a new referral for <%=lcase(p3)%>, including the results from these screening tests.</textarea>
	<%End If
	If rs2("RNOutcomeChewing") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=16 cols=120 name="RNOutcomeChewing">To be considered for transplant, patients have to be abstinent from tobacco and/or nicotine use for a minimum of 3 months.  Please schedule the following studies to document <%=p1%>'s abstinence from tobacco/nicotine:

1. Call <%=p1%> in for random urine nicotine screening. Patients should be contacted approximately monthly, but should have no more than 48 hours to submit a urine sample from the time you request it.   Failure to submit for a scheduled test, in the absence of acceptable justification, may be considered as a positive result.

2. Please order the following tests:
a. Nicotine
b. Cotinine
c. Nornicotine
d. Anabasine

3. Once <%=p1%> has documentation from 2 consecutive random monthly nicotine screens, please submit a new referral for <%=lcase(p3)%>, including the results from these screening tests.</textarea>
	<%End If
	If rs2("RNOutcomeDeclined") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=2 cols=120 name="RNOutcomeDeclined">At this time, <%=p1%> has declined to schedule an initial appointment with UW Medicine Lung Transplant Clinic. Should <%=lcase(p2)%> express interest in lung transplant in the future, please submit a new referral for <%=lcase(p3)%> at that time.</textarea>
	<%End If
	If rs2("RNOutcomeInsurance") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=7 cols=120 name="RNOutcomeInsurance">After thorough evaluation of <%=p1%>'s insurance coverage by our financial counseling department, it has been determined that <%=p1%> lacks sufficient coverage, or is covered by a program that requires the patient to receive service elsewhere.  <%=p1%> has been contacted by the Lung Transplant Financial Counselor and has received a comprehensive explanation of this situation. The Lung Transplant Financial Counselor can be reached at 206-598-1444.

If <%=p1%>'s insurance coverage should change in the future, please submit a new referral for <%=lcase(p3)%> and we would be glad to review the new coverage with the hope that <%=lcase(p2)%> could proceed with lung transplant consideration at UW Medicine.</textarea>
	<%End If
	If rs2("RNOutcomeInsuranceUW") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=7 cols=120 name="RNOutcomeInsuranceUW">After thorough evaluation of <%=p1%>'s insurance coverage by our financial counseling department, it has been determined that <%=p1%> lacks UW Medicine coverage, or is covered by a program that requires the patient to receive service elsewhere.  <%=p1%> has been contacted by the Lung Transplant Financial Counselor and has received a comprehensive explanation of this situation. The Lung Transplant Financial Counselor can be reached at 206-598-1444.

If <%=p1%>'s insurance coverage should change in the future, please submit a new referral for <%=lcase(p3)%> and we would be glad to review the new coverage with the hope that <%=lcase(p2)%> could proceed with lung transplant consideration at UW Medicine.</textarea>
	<%End If
	If rs2("RNOutcomeCaregiver") Then%>
		<br><br>
    	<textarea style='font:11pt Arial' rows=5 cols=120 name="RNOutcomeCaregiver">As you are aware, caregiver support is an essential component for a successful outcome after lung transplantation.  At this time, <%=p1%> is unable to identify caregivers that could support <%=lcase(p3)%> through all phases of the transplant process.  We have encouraged <%=lcase(p3)%> to thoroughly explore all caregiver support options within <%=lcase(p4)%> family and friend networks.  We have also provided <%=lcase(p3)%> with contact information for our social worker.  Once <%=p1%> is able to identify caregivers that can provide support throughout all phases of the transplant process, please submit a new referral for <%=lcase(p3)%>.</textarea>
	<%End If%>
	<br><br><textarea style='font:11pt Arial' rows=2 cols=120 name="bodyFtr">Thank you again for your kind referral.  Please feel free to contact us at 206-598-5277 if you have any questions or if you would like to speak with any member of our team. We look forward to working with you and <%=p1%>.</textarea>
	<br>
	<br>Sincerely,
	<br>
	<br>UW Medicine Lung Transplant Team
	<br><br><table cellpadding=0 cellspacing=0><tr valign=top><td width=30>CC:</td><td><textarea style='font:11pt Arial' rows=5 cols=40 name="bodyCC"></textarea></td></tr></table></p>
	<input type=submit name=btnSubmit value='Print Preview'></form>
	</body></html>
<%End If
rs1.Close
Set rs1 = Nothing
rs2.Close
Set rs2 = Nothing
conn_max.Close
Set conn_max = Nothing
%>