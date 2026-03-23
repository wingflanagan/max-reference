

<%

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Stop Smoking' and Miscellaneous=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

Do while not objRS1.EOF%>

<li><b> Stop using ALL forms of tobacco and marijuana - You need to submit a negative serum cannabinoid and cotinine lab test prior to beginning the work up testing listed below.</li>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Dietary' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li><b> Weight loss <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Strict Adherence' and Miscellaneous=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

Do while not objRS1.EOF%>

<li><b> Strict Adherence to Medical Regimen - This includes all dialysis and doctor appointments, and taking medications as prescribed. <%=objRS1("Other")%></li></b>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Records Requested' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li><b> Records Requested <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Procedure Note' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li><b> Records Requested <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Vaccination Records' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li><b> Vaccination Records: Hep A, Hep B, Influenza, Pneumonia, TDap <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Recent H&P' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li><b> Recent History and Physical or Clinic Note, medication list (especially events) <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Dialysis Center Report' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li><b> Dialysis Center Report: recent records (recent KT/V, problems, compliance concerns) <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Recent Labs' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li><b> Recent Labs from your nephrologist or dialysis center <%=objRS1("Other")%>
<%If objRS1("AtUW") then response.write "<br><i>You will be contacted by the UWMC Patient Care Coordinator </i>"%>	
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing






Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='GFR' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Please monitor labs, we are unable to list until GFR is 20 or less <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Prostate Specific Antigen' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Prostate Specific Antigen <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and (Study='Cardiac Stress' or Study='Cardiac Stress Part 1' or Study='Cardiac Stress Part 2' ) and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> <b>Cardiac stress</b> - Exercise test with Myocardial perfusion imaging. Upgrade to Adenosine or equivalent if unable to meet predicted maximal heart rate response <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='ECHO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF 
%>

<%if Request.Form("checkRevisit")=1 then%>
<li><b> Cardiac ECHO
<%else%>
<li><b> Cardiac ECHO <%=objRS1("Other")%>
<%end if%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Stress ECHO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF 
%>

<%if Request.Form("checkRevisit")=1 then%>
<li><b> Stress ECHO
<%else%>
<li><b> Stress ECHO <%=objRS1("Other")%>
<%end if%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Fibroscan' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF 
%>

<li><b> Fibroscan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study in ('Cardiac Consult','Cardiac Consult (Edmonds)') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Cardiac consult <%=objRS1("Other")%> 
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study in ('Cardiac Consult (Eastside Specialty Clinic)') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Cardiac consult: Dr. Alec Moorman, UW Medicine Regional Heart Center Cardiology Clinic at Eastside Specialty Center, in Bellevue WA. You will be called to schedule this appointment.
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Cardiac MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<br>
	<%=icounter%>. Cardiac MRI <%=objRS1("Other")%>
	<%objRS1.MoveNext
	Loop%></b>

		<%objRS1.Close
		Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Coronary Angio' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Coronary Angiogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Duplex Carotid Arterial' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Vascular arterial duplex: carotid arterial <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Caregiver Requirement' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Transplant Caregiver Requirement:</b> 24 hour caregiver is required for the post transplant period.  The caregiver must be healthy enough to provide physical assistance, if needed, and must be able to drive. Reliable transportation is required. You and your caregiver/s are expected to spend a substantial amount of time in the Seattle area after transplant surgery. <b>It is mandatory that you bring your caregiver on your next visit with the Transplant Team.</b>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Duplex Iliac, Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Vascular arterial duplex: iliac and lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Duplex Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Vascular arterial duplex: lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Duplex Carotid, Iliac, Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Vascular arterial duplex: carotid, iliac and lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study in ('CTA','CT Aortogram') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> CT aortogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Surgeon Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<%if Request.Form("checkRevisit")=1 then%>
<li><b> Transplant Surgeon
<%else%>
<li><b> Transplant Surgeon Visit <%=objRS1("Other")%>
<%end if%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Team Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<%if Request.Form("checkRevisit")=1 then%>
<li><b> Transplant Team
<%else%>
<li><b> Transplant Team Visit <%=objRS1("Other")%></b>
<%end if%>
<b>with Surgeon, Social Worker, Nurse Coordinator, Pharmacist and Dietician once your transplant workup testing is completed. During this visit your primary and back-up caregivers for transplant are required to come with you. Your nurse coordinator will cancel your appointment if it was discovered that you came alone without your caregivers.</b> During this visit you will also complete multiple blood test to identify your blood and HLA type. 

<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Nephrology Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<%if Request.Form("checkRevisit")=1 then%>
<li><b> Transplant Nephrology
<%else%>
<li><b> Transplant Nephrology visit <%=objRS1("Other")%>
<%end if%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> <%=objRS1("Other")%> ultrasound
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Abdominal US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Complete Abdominal Ultrasound <%=objRS1("Other")%></b>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Renal US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Renal ultrasound
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> CT-<%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Abdominal CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Abdominal CT
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='CT KUB' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> CT KUB (Kidney, Ureter and Bladder)
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Abdominal MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Abdominal MRI
<%objRS1.MoveNext
Loop%></b>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and (Study='CTAbdomen' or Study='CT Abdomen' ) and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Abdominal CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and (Study='CT Chest' or Study='CTChest' or Study='Chest CT') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Chest CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Chest/Abdomen CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Chest/Abdomen CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Chest/Abdomen/Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Chest/Abdomen/Pelvis CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Abdomen/Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Abdomen/Pelvis CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and (Study='Colon' or Study='Colonoscopy' ) and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Colonoscopy <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='EGD' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> EGD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Pelvis US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Pelvis Ultrasound <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='MORL' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> MORL: Molecular Otolaryngology and Renal Research Laboratories <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='VCUG' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> VCUG <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='BVI&Uroflow' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> BVI with uroflow <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='PVR&Uroflow' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> PVR with uroflow <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='PVR' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> PVR <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='CXR' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Chest x-ray <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='EKG' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> EKG <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Pap Smear' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Recent PAP smear <%=objRS1("Other")%></b>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Mammogram' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Mammogram <%=objRS1("Other")%></b>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='ABO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Blood type needed for transplant listing <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='D&A Assessment' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Drug and Alcohol Assessment <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='PPD skin test' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Results of PPD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Vaccinations' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Vaccinations: <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing




Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Renal Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Re-visit in kidney care clinic <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='ID Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Infectious Disease Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Oncology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Oncology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Vascular Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Vascular Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Hematology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Hematology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Rheumatology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Rheumatology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Dermatology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Dermatology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Endocrine Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Endocrine Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Financial Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Financial Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<br>
	<%=icounter%>. MRI <%=objRS1("Other")%>
	<%objRS1.MoveNext
	Loop%></b>
		<%objRS1.Close
		Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Social work' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<%if Request.Form("checkRevisit")=1 then%>
<li><b>Social Work. Please have care giver(s) accompany you.
<%else%>
<li><b> Follow up with <%If len(objRS("SocialWorker"))>0 then response.write objRS("SocialWorker") else response.write "Jeff Harder"%>, MSW to discuss your post-transplant care plan further. <%If len(objRS("SocialWorker"))>0 then response.write objRS("SocialWorker") else response.write "Jeff Harder"%> can be reached at <%If objRS("SocialWorker")="Jeff Harder" then response.write "206-598-4676" else response.write "206-597-3791"%>. <%=objRS1("Other")%>
<%end if%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and (Study='Psych' or Study='Psych Consult') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Psychiatry consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and (Study='Pulm consult' or Study='Pulmonary consult')  and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Pulmonary consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Dental' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Transplant dental clearance</b> - Please take the dental clearance form with you to your dentist's office. Please have your dentist fax the completed form to 206-598-2201 and retain a copy for your personal records.   <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Hepatology consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Hepatology consult - This is to determine candidacy and risk for kidney transplant. You will be contacted by Hepatology Department at UWMC to schedule this visit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Neurology consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Neurology consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Education' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Transplant Education: Review the DVD and education manual
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Education Manual Link' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Transplant Education Manual Link: Review the online guide accessible via the URL: <u>http://www.uwmedicine.org/services/kidney/Documents/Kidney-and-Pancreas-Transplant-Guide.pdf</u>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='PVD' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> PVD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Barium Enema' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Barium Enema <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Biopsy' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Biopsy <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='24CrCL/Total Protein' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> 24CrCL/Total Protein <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Dexascan' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Dexascan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='EUS' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> EUS <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='R:R Variability' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> R:R Variability <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='UGI with SBFT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> UGI with SBFT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Fitness/Exercise' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Increase activity and exercise to improve fitness - recommend dedicated walking program to increase endurance, build muscle and assist with weight loss. <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Neck CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Neck CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='PET CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> PET CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='GI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> GI Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Urology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Urology Consult  <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Ophthalmology' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Ophthalmology <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='ABGs' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> ABGs <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='PFT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> PFT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Pelvis CT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Pelvis MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Pelvis MRI <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Thyroid US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Thyroid US <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Thyroid Function test' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Thyroid Function test <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Surgeon Visit (8th floor)'  and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Team Visit (8th floor)' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Pre Transplant Consents' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> Pre Transplant Consents - Read, sign and return <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Diabetes Care Clinic' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Tx Nephrology Revisit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<%if Request.Form("checkRevisit")=1 then%>
<li><b> Transplant Nephrology
<%else%>
<li><b> Transplant Nephrology Revisit <%=objRS1("Other")%>
<%end if%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Miscellaneous=1 and Study='Other specify' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li><b> <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%></b>
<%objRS1.Close
Set objRS1 = Nothing



%>
</b>