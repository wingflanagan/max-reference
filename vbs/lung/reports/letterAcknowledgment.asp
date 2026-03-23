<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
Dim conn_max,rs1,rs2,hdr,htm,p1,p2,p3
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
	If Len(Request.Form("body1")) > 0 Then htm = htm & "<br><br>"&Request.Form("body1")
	If rs2("AcknowNeedDemo") Or rs2("AcknowNeedNPI") Or rs2("AcknowNeedDx") Or rs2("AcknowNeedNotes") Or rs2("AcknowNeedPFTs") Or rs2("AcknowNeedChestCT") Or rs2("AcknowNeedCardiacStudies") Or rs2("AcknowNeedRCath") Or rs2("AcknowNeedLCath") Then
  		htm = htm & "<br><br>"
  		If rs2("AcknowNeedDemo") Then htm = htm & "<li>Patient Demographics</li>"
  		If rs2("AcknowNeedNPI") Then htm = htm & "<li>Physician NPI number</li>"
  		If rs2("AcknowNeedDx") Then htm = htm & "<li>Patient Diagnosis</li>"
  		If rs2("AcknowNeedNotes") Then htm = htm & "<li>Recent Chart Notes (H&P and 6-12 months of notes)</li>"
  		If rs2("AcknowNeedPFTs") Then htm = htm & "<li>Serial PFTs</li>"
  		If rs2("AcknowNeedChestCT") Then htm = htm & "<li>Chest CT Reports</li>"
  		If rs2("AcknowNeedCardiacStudies") Then htm = htm & "<li>Echocardiogram</li>"
  		If rs2("AcknowNeedRCath") Then htm = htm & "<li>Right Heart Cath</li>"
  		If rs2("AcknowNeedLCath") Then htm = htm & "<li>Left Heart Cath</li>"
	    If Len(Request.Form("body0")) > 0 Then htm = htm & "<br><br>"&Request.Form("body0")
	End If
	If Len(Request.Form("body2")) > 0 Then htm = htm & "<br><br>"&Request.Form("body2")
	If Len(Request.Form("body3")) > 0 Then htm = htm & "<br><br>"&Request.Form("body3")
	If Len(Request.Form("body4")) > 0 Then htm = htm & "<br><br>"&Request.Form("body4")
	htm = htm & "<br><br>Sincerely,<br><br>UW Medicine Lung Transplant Team</p>"
	htm = Replace(htm,vbCrLf,"<BR>")
	htm = Replace(htm,Chr(34),"''")
	Response.Write htm
	htm = htm & "</body></html>"
	%>
	<html><body bgcolor=white style="font:11pt Arial">
	<p style='page-break-before: always'>
	<form action="letterAcknowledgment.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>" method=post>
	<input type=hidden name=Action value=Send>
	<input type=hidden name=note value="<%=htm%>">
	<input type=submit name=btnSubmit value="Send to ORCA">
	</form></body></html>
<%Else%>
	<html><body bgcolor=white style="font:11pt Arial">
	<form action="letterAcknowledgment.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>" method=post>
	<input type="hidden" name="Action" value="Print">
	<%
	If rs2("Gender")="F" Then
		p1 = "Ms. " & rs2("LastName")
		p2 = "She"
		p3 = "Her"
	Else
		p1 = "Mr. " & rs2("LastName")
		p2 = "He"
		p3 = "His"
	End If
	Response.Write hdr & "<br><br>"
	If rs2("AcknowNeedDemo") Or rs2("AcknowNeedNPI") Or rs2("AcknowNeedDx") Or rs2("AcknowNeedNotes") Or rs2("AcknowNeedPFTs") Or rs2("AcknowNeedChestCT") Or rs2("AcknowNeedCardiacStudies") Or rs2("AcknowNeedRCath") Or rs2("AcknowNeedLCath") Then%>
    	<textarea style='font:11pt Arial' rows=2 cols=120 name="body1">Thank you for your referral/inquiry to the University of Washington Lung Transplant Program. To most expeditiously evaluate <%=p1%> for lung transplant, we will need the following information and records:</textarea><br><br>
    	<%
		If rs2("AcknowNeedDemo") Then Response.Write "<li>Patient Demographics</li>"
		If rs2("AcknowNeedNPI") Then Response.Write "<li>Physician NPI number</li>"
		If rs2("AcknowNeedDx") Then Response.Write "<li>Patient Diagnosis</li>"
		If rs2("AcknowNeedNotes") Then Response.Write "<li>Recent Chart Notes (H&P and 6-12 months of notes)</li>"
		If rs2("AcknowNeedPFTs") Then Response.Write "<li>Serial PFTs</li>"
		If rs2("AcknowNeedChestCT") Then Response.Write "<li>Chest CT Reports</li>"
		If rs2("AcknowNeedCardiacStudies") Then Response.Write "<li>Echocardiogram</li>"
		If rs2("AcknowNeedRCath") Then Response.Write "<li>Right Heart Cath</li>"
		If rs2("AcknowNeedLCath") Then Response.Write "<li>Left Heart Cath</li>"
		%>
    	<br><br><textarea style='font:11pt Arial' rows=2 cols=120 name="body0">Once we receive the above data <%=p1%> will be contacted by a transplant nurse coordinator.  <%=p3%> records will be reviewed and an initial appointment with a transplant pulmonologist in the Lung Transplant Clinic may be scheduled.</textarea><br>
	<%Else%>
    	<textarea style='font:11pt Arial' rows=3 cols=120 name="body1">Thank you for your referral/inquiry to the University of Washington Lung Transplant Program.  <%=p1%> will be contacted by a transplant nurse coordinator.  <%=p3%> records will be reviewed and an initial appointment with a transplant pulmonologist in the Lung Transplant Clinic may be scheduled.</textarea><br>
	<%End If
	If rs2("AcknowNeedLVRS") Then%>
		<textarea style='font:11pt Arial' rows=12 cols=120 name="body2">For patients with emphysema/COPD, we are committed to offering consideration for all surgical treatment options. Accordingly, we have shared your referral with our Lung Volume Reduction Surgery (LVRS) Program as the initial step in their evaluation. The LVRS Program Nurse Coordinator is Diane Lockhart, RN, and she can be reached at 206-598-3724. Ms. Lockhart will communicate with <%=p1%> regarding LVRS and will be in contact with your office to request the testing required for LVRS evaluation. As you are aware, the process for LVRS evaluation can take several weeks or months to fully complete. Please feel free to contact Ms. Lockhart regarding the status of the LVRS evaluation for <%=p1%>.

If it is determined that a lung transplant is the most appropriate treatment option, <%=p1%> will be redirected to the UW Medicine Lung Transplant Program. The Lung Transplant Nurse Coordinator will contact <%=p1%> to review the lung transplant process.  Updated records may be requested at that time.  <%=p3%> records will be reviewed and an initial appointment with a transplant pulmonologist in the Lung Transplant Clinic may be scheduled.</textarea><br>
    <%End If%>
	<textarea style='font:11pt Arial' rows=7 cols=120 name="body3">Following the initial appointment in the UW Medicine Lung Transplant Clinic and a detailed discussion with the patient and <%=lcase(p3)%> support system, a plan will be outlined for the next steps in the patient's evaluation as a possible lung transplant candidate.  We appreciate your willingness to assist <%=p1%> and <%=lcase(p3)%> family with scheduling diagnostic and laboratory testing, should <%=lcase(p2)%> wish to complete <%=lcase(p3)%> pre-transplant evaluation in <%=lcase(p3)%> home community. At the completion of all diagnostic tests and consultative appointments <%=p1%>'s case will be presented to the UW Medicine Lung Transplant Recipient Selection Committee for a determination regarding their candidacy for placement on the lung transplant waiting list.</textarea>
	<br><textarea style='font:11pt Arial' rows=2 cols=120 name="body4">Again, thank you for the opportunity to work together with you as we consider <%=p1%> for lung transplant. Please feel free to contact the lung transplant team if we can be of any assistance.</textarea>
	<br>
	<br>Sincerely,
	<br>
	<br>UW Medicine Lung Transplant Team</p>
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