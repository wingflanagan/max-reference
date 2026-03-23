<%
Dim conn_max,rsPat,rsPrv
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rsPat = conn_max.Execute("SELECT d.*,t.TxDate" & _
" FROM PatientDemographic d left join LungTransplants t ON d.PatientID = t.PatientID" & _
" WHERE d.PatientID = " & Request("ID") & _
" ORDER BY t.TxDate desc")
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
<p>We appreciate the opportunity to jointly care for <%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%> who underwent lung transplantation on <%=rsPat("TxDate")%>.  Due to many complications relating to lung transplant and the required immunosuppressive medications, monitoring of health maintenance parameters is essential to optimize the health of patients following surgery.  We have provided rough guidelines for health maintenance screening for our lung transplant recipients, although these recommendations may change depending on the clinical situation and your expertise.  We ask that you help to monitor your patient for health complications that are common following lung transplantation and contact us with any questions regarding clinical findings, medication interactions, or any other issues.
<p><b><u>Cholesterol</u></b> - based on the data from the International Society for Heart and Lung Transplantation (ISHLT) Registry, over &frac14; of lung transplant recipients are diagnosed with hyperlipidemia at 1 year post-transplant and nearly 60% by 5 years post-transplant.  For this reason, we obtain a baseline lipid panel at the time of evaluation for lung transplant and request patients are initiated on treatment if previously undiagnosed hyperlipidemia is found.  Following lung transplantation, patients are started on a low-dose statin for the anti-inflammatory properties thus the statin should not be discontinued unless clinically contraindicated.  Despite low-dose statin, we recommend all patients receive a screening lipid panel at 1 year post-transplant followed by annually or more frequently if indicated by risk factors and/or national guidelines.
<p><input type=checkbox> Screening lipid panel at annually starting at 1 year post-transplant (or more frequently if indicated)
<br>&nbsp;<p><b><u>Hypertension</u></b> - based on the ISHLT Registry data, over &frac12; of lung transplant recipients are diagnosed with hypertension at 1 year post-transplant and over 80% by 5 years post-transplant.  For this reason, we recommend screening for hypertension with every clinic visit.  If initiation of medication is indicated, it is important to know that some medications, particularly diltiazem, can have significant interactions with immunosuppressive medications such as tacrolimus and cyclosporine.  We ask that you contact us with any medication changes if there is any question of interaction with transplant-related medications.
<p><input type=checkbox> Screen for hypertension with every clinic visit
<br>&nbsp;<p><b><u>Renal insufficiency</u></b> - based on ISHLT Registry data, nearly &frac14; of lung transplant recipients will have some amount of renal dysfunction at 1 year post-transplant.  The majority of patients will have a creatinine <2.5 mg/dL, although some patients may experience more severe renal insufficiency requiring dialysis or renal transplant.  By 5 years post-transplant, over &frac12; of lung transplant recipients will have some amount of renal dysfunction.  We monitor creatinine with every lung transplant clinic visit and will make adjustments to immunosuppressive drug levels as indicated to minimize further renal damage.  We ask that you monitor creatinine as clinically indicated and if there are new abnormalities, please do not hesitate to contact us for possible medication changes.
<p><input type=checkbox> Screen for renal dysfunction as clinically indicated - please contact us with new abnormalities so that we may adjust medications as possible
<br>&nbsp;<p><b><u>Diabetes</u></b> - based on ISHLT Registry data, nearly &frac14; of lung transplant recipients will be diagnosed with diabetes (beyond the initial post-transplant steroid-induced hyperglycemia) and 40% will be diagnosed with diabetes by 5 years post-transplant.  We recommend screening for diabetes every 3 years or more frequently if indicated by risk factors and/or national guidelines.
<p><input type=checkbox> Screen for diabetes every 3 years (or more frequently if clinically indicated)
<br>&nbsp;<p><b><u>Osteoporosis</u></b> - due to the chronic administration of glucocorticoids, many lung transplant recipients will develop bone density loss over time.  Over the first year post-transplant, recipients receive large doses of glucocorticoids that will likely have the greatest impact on their post-transplant baseline bone density.  For this reason, we recommend a screening bone density scan at 1 year post-transplant followed by every 1-5 years as clinically indicated depending on initial bone density results and clinical risk factors.  In addition, we recommend all patients remain on calcium and Vitamin D supplementation unless clinically contraindicated.
<p><input type=checkbox> Screening bone density exam at 1 year post-transplant and every 1-5 years thereafter as clinically indicated
<br><input type=checkbox> Recommend Vitamin D level annually and as clinically indicated to assure appropriate supplementation
<br>&nbsp;<p><b><u>Malignancy</u></b> - due to chronic immunosuppression and administration of other medications (i.e. voriconazole), the risk of malignancy is increased following lung transplantation particularly for skin cancer.  Accordingly to the ISHLT Registry data, after 1 year post-transplant, non-lymphoma malignancy accounts for 8-13% of all deaths of lung transplant recipients.  We recommend annual skin exams performed either by you or a dermatologist as well as routine cancer screening as per national guidelines.  Please contact us if malignancy is diagnosed as we may be able to reduce the immunosuppression doses to optimize treatment and minimize recurrence.
<p><input type=checkbox> Screen for skin cancer with skin exams annually and as clinically indicated
<br><input type=checkbox> Screen for other cancers as per national guidelines or as clinically indicated
<br>&nbsp;<p><b><u>Vaccines</u></b> - we recommend all lung transplant recipients stay up-to-date on routine vaccinations as a preventative measure for post-transplant infections.  All recipients will have had basic vaccinations prior to listing for transplant (HAV, HBV, influenza, Prevnar, Pneumovax, Tdap, MMR if indicated, and Zostavax/Varivax if indicated).  Following lung transplantation, live vaccines are contraindicated due to chronic immunosuppression (i.e. Zostavax/Varivax, intranasal influenza, MMR, oral typhoid, etc.).  We recommend all recipients receive annual influenza vaccination unless clinically contraindicated as well meet guidelines for pneumococcal vaccination with Pneumovax (every 5 years x2 vaccines then 1 additional vaccine after age 65 years if not already received).
<p><input type=checkbox> Recommend annual influenza IM vaccination unless clinically contraindicated
<br><input type=checkbox> Recommend pneumococcal vaccination with Pneumovax per national guidelines (see above) unless clinically contraindicated
<br><input type=checkbox> Live vaccines are contraindicated following lung transplantation due to chronic immunosuppression
<br>&nbsp;<p><b><u>Ophthalmology</u></b> - due to the chronic administration of glucocorticoids, many lung transplant recipients will develop glaucoma or cataracts.  All recipients should have an eye exam to evaluate for these complications every 1-2 years.
<p><input type=checkbox> Recommend eye exam to screen for glaucoma or cataracts every 1-2 years or as clinically indicated
<br>&nbsp;<p><b><u>Other</u></b> - due to the chronic administration of immunosuppression, lung transplant recipients are at increased risk for infections.  All recipients should maintain adequate dental care to minimize the risk of dental infections.
<p><input type=checkbox> Recommend dental cleaning/exam every 6-12 months as determined by the dentist or as clinically indicated - please note, routine antibiotic prophylaxis is NOT needed for lung transplant recipients
<br>&nbsp;<p>Patient Contact Information:
<br><%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%>
<br><%=rsPat("Address")%>
<%If Len(rsPat("Address2")) > 0 Then Response.Write "<br>"&rsPat("Address2")%>
<br><%=rsPat("City")%>,&nbsp;<%=rsPat("State")%>&nbsp;<%=rsPat("Zip")%>
<%If Len(rsPat("HomePhone")) > 0 Then Response.Write "<br>Home "&rsPat("HomePhone")%>
<%If Len(rsPat("CellPhone")) > 0 Then Response.Write "<br>Cell "&rsPat("CellPhone")%>
<%If Len(rsPat("WorkPhone")) > 0 Then Response.Write "<br>Work "&rsPat("WorkPhone")%>
<p>Thank you again for your assistance in caring for <%=rsPat("FirstName")%>&nbsp;<%=rsPat("LastName")%> following lung transplantation.  We appreciate your help to minimize post-transplant complications and the associated morbidity and mortality that may arise.  Please do not hesitate to contact us with any questions at any time.  You can call our Post-Transplant office at 206-598-5668.
<p>Sincerely,
<br>University of Washington Lung Transplant Team
<br>1959 NE Pacific Street
<br>Box 356175
<br>Seattle, WA 98195
<br>(206) 598-5668 (office)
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