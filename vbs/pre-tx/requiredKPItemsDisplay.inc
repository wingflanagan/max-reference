

<%

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Stop Smoking' and Required=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

Do while not objRS1.EOF%>

<li> Stop Smoking - Negative serum cannabinoid and cotinine lab test required prior to beginning the work up testing listed below. Allow 6 weeks after smoking before having this lab test</li>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Study='Strict Adherence' and Required=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

Do while not objRS1.EOF%>

<li> Strict Adherence to Medical Regimen - This includes all dialysis and doctor appointments, and taking medications as prescribed. <%=objRS1("Other")%></li>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Dietary' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li> Weight loss - Please notify us when you achieved your weight loss goal within 6 months. <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Records Requested' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li> Records Requested <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Vaccination Records' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li> Vaccination Records: Hep A, Hep B, Influenza, Pneumonia, TDap <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Recent H&P' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li> Recent History and Physical or Clinic Note, medication list (especially events) <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Dialysis Center Report' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li> Dialysis Center Report: recent records (recent KT/V, problems, compliance concerns) <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Recent Labs' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>
<li> Recent Labs from your nephrologist or dialysis center <%=objRS1("Other")%>
<%If objRS1("AtUW") then response.write "<br><i>You will be contacted by the UWMC Patient Care Coordinator </i>"%>	
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing






Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='GFR' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Please monitor labs, we are unable to list until GFR is 20 or less <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Prostate Specific Antigen' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Prostate Specific Antigen <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Cardiac Stress' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Cardiac stress - Exercise test with Myocardial perfusion imaging. Upgrade to Adenosine or equivalent if unable to meet predicted maximal heart rate response <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='ECHO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF 
%>

<li> Cardiac ECHO <%=objRS1("Other")%>
<%objRS1.MoveNext
loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Stress ECHO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF 
%>

<li> Stress ECHO <%=objRS1("Other")%>
<%objRS1.MoveNext
loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study in ('Cardiac Consult (Eastside Specialty Clinic)') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Cardiac consult: Dr. Alec Moorman, UW Medicine Regional Heart Center Cardiology Clinic at Eastside Specialty Center, in Bellevue WA. You will be called to schedule this appointment.
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study in ('Cardiac Consult','Cardiac Consult (Edmonds)') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Cardiac consult <%=objRS1("Other")%> 
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Cardiac MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<br>
	<%=icounter%>. Cardiac MRI <%=objRS1("Other")%>
	<%objRS1.MoveNext
	Loop%>

		<%objRS1.Close
		Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Coronary Angio' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Coronary Angiogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Duplex Carotid Arterial' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Vascular duplex: carotid arterial <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Duplex Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Vascular duplex: lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Duplex Iliac, Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Vascular duplex: iliac and lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Duplex Carotid, Iliac, Low Ext Artery' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Vascular duplex: carotid, iliac and lower extremity arteries <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study in ('CTA','CT Aortogram') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> CT aortogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Tx Surgeon Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Transplant surgeon visit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Tx Team Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Transplant team visit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Tx Nephrology Visit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Transplant Nephrology visit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> <%=objRS1("Other")%> ultrasound
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Abdominal US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Complete Abdominal Ultrasound <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Renal US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Renal ultrasound
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> CT-<%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Abdominal CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Abdominal CT
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='CT KUB' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> CT KUB (Kidney, Ureter and Bladder)
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Abdominal MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Abdominal MRI
<%objRS1.MoveNext
Loop%>

<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and (Study='CTAbdomen' or Study='CT Abdomen' ) and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Abdominal CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and (Study='CT Chest' or Study='CTChest' or Study='Chest CT') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Chest CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Chest/Abdomen CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Chest/Abdomen CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Chest/Abdomen/Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Chest/Abdomen/Pelvis CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Abdomen/Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Abdomen/Pelvis CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and (Study='Colon' or Study='Colonoscopy' ) and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Colonoscopy <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='EGD' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> EGD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Pelvis US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Pelvis Ultrasound <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='VCUG' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> VCUG <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='BVI&Uroflow' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> BVI with uroflow <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='PVR&Uroflow' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> PVR with uroflow <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='CXR' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Chest x-ray <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='EKG' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> EKG <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Pap Smear' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Recent PAP smear <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Mammogram' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Mammogram <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='ABO' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Blood type needed for transplant listing <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='D&A Assessment' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Drug and Alcohol Assessment <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='PPD skin test' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Results of PPD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Vaccinations' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Vaccinations: <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing




Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Renal Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Re-visit in kidney care clinic <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='ID Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Infectious Disease Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Vascular Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Vascular Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Hematology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Hematology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Rheumatology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Rheumatology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Dermatology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Dermatology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Endocrine Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Endocrine Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Oncology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Oncology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<br>
	<%=icounter%>. MRI <%=objRS1("Other")%>
	<%objRS1.MoveNext
	Loop%>
		<%objRS1.Close
		Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Social work' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Follow up with Jeff Harder, MSW to discuss your post-transplant care plan further. Jeff Harder can be reached at 206-598-4676.  <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and (Study='Psych' or Study='Psych Consult') and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Psychiatry consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and (Study='Pulm consult' or Study='Pulmonary consult')  and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Pulmonary consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Dental' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Transplant dental clearance - Please take the dental clearance form with you to your dentist's office. Please have your dentist fax the completed form to 206-598-2201 and retain a copy for your personal records. <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Hepatology consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Hepatology consult - This is to determine candidacy and risk for kidney transplant. You will be contacted by Hepatology Department at UWMC to schedule this visit 
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Neurology consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Neurology consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Tx Education' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Transplant Education: Review the DVD and education manual
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='PVD' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> PVD <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Barium Enema' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Barium Enema <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Biopsy' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Biopsy <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='24CrCL/Total Protein' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> 24CrCL/Total Protein <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Fitness/Exercise' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Increase activity and exercise to improve fitness - recommend dedicated walking program to increase endurance, build muscle and assist with weight stability or loss. <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Dexascan' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Dexascan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='EUS' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> EUS <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='R:R Variability' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> R:R Variability <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='UGI with SBFT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> UGI with SBFT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Neck CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Neck CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='PET CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> PET CT scan <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='GI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> GI Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Urology Consult' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Urology Consult <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Ophthalmology' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Ophthalmology <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='ABGs' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> ABGs <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='PFT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> PFT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Pelvis CT' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Pelvis CT <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Pelvis MRI' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Pelvis MRI <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Thyroid US' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Thyroid US <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Thyroid Function test' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Thyroid Function test <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing


Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Tx Surgeon Visit (8th floor)'  and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Tx Team Visit (8th floor)' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Pre Transplant Consents' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Pre Transplant Consents - Read, sign and return <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Diabetes Care Clinic' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> <%=objRS1("Study")&" "&objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Tx Nephrology Revisit' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> Transplant Nephrology Revisit <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select* from AdditionalStudies where Required=1 and Study='Other specify' and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&Request.Form("txtRefID")&")", oConn, 1, 3

do while not objRS1.EOF
%>

<li> <%=objRS1("Other")%>
<%objRS1.MoveNext
Loop%>
<%objRS1.Close
Set objRS1 = Nothing



%>
