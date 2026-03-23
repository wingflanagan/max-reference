<%
Dim conn_max,rs,rsProv,donorABO
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
%>
<html><body bgcolor=white style="font:8pt Arial">
<%If Request("btnSubmit") <> "Print Preview" Then%>
	<form action="RemoteLabOrder.asp?ID=<%=Request("ID")%>" method=post>
	<input type=submit name=btnSubmit value="Print Preview"><p/>
<%End If%>
<table cellpadding=0 cellspacing=2>
<tr valign=top>

<td>
<table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial;width:250px;table-layout:fixed">
<tr valign=baseline><td>LOCATION</td><td>LNGOUT-</td></tr>
<tr><td>UW Medicine Pt #</td><td>U<%=Replace(rs("HospitalNum"),"-","")%></td></tr>
<tr><td>NAME</td><td><%=rs("LastName")%>,&nbsp;<%=rs("FirstName")%></td></tr>
<tr><td>DOB</td><td><%=rs("DOB")%></td></td></tr>
<tr><td>GENDER</td><td>
<%If rs("Gender") = "M" Then
	Response.Write "Male"
ElseIf rs("Gender") = "F" Then
	Response.Write "Female"
End If%>
</td></tr>
</table>
</td>

<td>
<table border=1 cellpadding=2 cellspacing=0 style="font:9pt Arial;width:297px;table-layout:fixed">
<tr><td align=center nowrap><b><font size=+1>CLINICAL LAB REQUEST</font>
<br>UW MEDICINE
<br>LABORATORY MEDICINE COMMUNITY SERVICES
<br><font size=+1>TRANS/OUT</font> - Continuity of Care
<br>Community Services
<br>206-598-6066 or 800-713-5198
<br>After Hours: 206-598-6224
</td></tr>
</table>
</td>

<td>
<table border=1 cellpadding=2 cellspacing=0 style="font:8pt Arial;width:250px;table-layout:fixed">
<tr><td>UW LAB ACC#</td><td>&nbsp;</td></tr>
<tr><td>LOGGED IN BY</td><td>&nbsp;</td></tr>
<tr><td>PROCESSED BY</td><td>&nbsp;</td></tr>
</table>
</td></tr>
</table>

<table cellpadding=0 cellspacing=2 style="font:8pt Arial">
<tr valign=top><td>

<table border=1 width=400 cellpadding=2 cellspacing=0 style="font:8pt Arial">
<tr><td width=50%>ORDERING CLINICIAN<br>Lease, Erika</td>
<td>NPI<br>1659573343</td></tr>
<tr><td colspan=2><table border=0 cellpadding=0 cellspacing=0 style="font:8pt Arial">
<tr valign=baseline><td width=175 align=right>SPECIMEN TYPE</td><td>&nbsp;&nbsp;</td><td nowrap><input type=checkbox name=serum value=1 <%If Request("serum") = 1 Then Response.Write "checked"%>>Serum
<input type=checkbox name=blood value=1 <%If Request("blood") = 1 Then Response.Write "checked"%>>Whole Blood
<input type=checkbox name=plasma value=1 <%If Request("plasma") = 1 Then Response.Write "checked"%>>Plasma<br>
<input type=checkbox name=othSpec value=1 <%If Request("othSpec") = 1 Then Response.Write "checked"%>>Other: ________________________
</td></tr>
</table></td></tr>
<tr><td colspan=2><table border=0 cellpadding=0 cellspacing=0 style="font:8pt Arial">
<tr valign=baseline><td width=175 align=right>DAY & TIME COLLECTED<br>
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<input name=dttm type=text size=20 style='font:8pt Arial'></input>"
Else
	Response.Write Request("dttm")
End If%>
</td><td>&nbsp;&nbsp;</td><td><input type=checkbox name=trough value=1 <%If Request("trough") = 1 Then Response.Write "checked"%>>Trough
<input type=checkbox name=am value=1 <%If Request("am") = 1 Then Response.Write "checked"%>>AM<br>
<input type=checkbox name=plasma2 value=1 <%If Request("plasma2") = 1 Then Response.Write "checked"%>>Plasma
<input type=checkbox name=pm value=1 <%If Request("pm") = 1 Then Response.Write "checked"%>>PM
</td></tr>
</table></td></tr>
<tr><td colspan=2>SEND REPORT TO (HOSPITAL, CLINIC, PHYSICIAN)<br>&nbsp;</td></tr>
<tr><td colspan=2>Address<br>&nbsp;</td></tr>
<tr><td colspan=2>
<table border=0 cellpadding=0 cellspacing=0 style="font:8pt Arial">
<tr><td width=200>City<br>&nbsp;</td><td width=125>State<br>&nbsp;</td><td>Zip Code<br>&nbsp;</td></tr>
</table></td></tr>
<tr><td colspan=2>Telephone<br>&nbsp;</td></tr>
<tr><td colspan=2 bgcolor=lightgrey align=center><b>For Billing purposes, please choose one of the following.</td></tr>
<tr><td colspan=2><input type=checkbox name=bProv value=1><b>BILL TO SENDING LOCATION<br>&nbsp;</td></tr>
<tr><td colspan=2>Address<br>&nbsp;</td></tr>
<tr><td colspan=2>
<table border=0 cellpadding=0 cellspacing=0 style="font:8pt Arial">
<tr><td width=200>City<br>&nbsp;</td><td width=125>State<br>&nbsp;</td><td>Zip Code<br>&nbsp;</td></tr>
</table></td></tr>
<tr><td colspan=2>Telephone<br>&nbsp;</td></tr>
<tr><td colspan=2><input type=checkbox name=bProv value=1><b>BILL TO PATIENT<br>&nbsp;</td></tr>
<tr><td colspan=2>Address<br>&nbsp;</td></tr>
<tr><td colspan=2>
<table border=0 cellpadding=0 cellspacing=0 style="font:8pt Arial">
<tr><td width=200>City<br>&nbsp;</td><td width=125>State<br>&nbsp;</td><td>Zip Code<br>&nbsp;</td></tr>
</table></td></tr>
<tr><td colspan=2>Telephone<br>&nbsp;</td></tr>
<tr><td colspan=2><input type=checkbox name=bProv value=1><b>BILL TO INSURANCE<br>&nbsp;</td></tr>
<tr><td colspan=2>SUBSCRIBER ID Number<br>&nbsp;</td></tr>
<tr><td colspan=2>Group Number<br>&nbsp;</td></tr>
<tr><td colspan=2>
<table border=0 cellpadding=0 cellspacing=0 style="font:8pt Arial">
<tr><td width=133>Premera Blue Cross<br>&nbsp;</td><td width=133>Regence<br>&nbsp;</td><td>DSHS (Attached Coupon)<br>&nbsp;</td></tr>
</table></td></tr>
<tr><td colspan=2 align=center bgcolor=lightgrey>
Medicare (please answer the required question below)<br>
Is this a hospital outpatient or inpatient?<br>
<input type=checkbox name=oiYes value=1 <%If Request("oiYes") = 1 Then Response.Write "checked"%>>Yes
<input type=checkbox name=oiNo value=1 <%If Request("oiNo") = 1 Then Response.Write "checked"%>>No
</td></tr>
<tr><td colspan=2>
<b>HCFA MEDICAL NECESSITY INFORMATION</b><br>
It is our policy to provide health care providers with the ability to order only those lab tests medically necessary for the individual patient and to ensure that the convenience of ordering standard panels and custom profiles does not impact this ability.  While we recognize the value of this convenience, indiscriminate use of panel and profiles can lead to ordering tests that are not medically necessary.  Therefore, all tests offered in our panels and profiles can be ordered individually as well.  If a component test is not listed individually on the request form, it may be written on the "Other" line (#11).  We encourage you to order individual tests or a less inclusive profile when not all of the tests included in the panel or profile are medically necessary for the individual patient.
</td></tr>
<tr><td colspan=2>Other Insurance - Name<br>&nbsp;</td></tr>
<tr><td colspan=2>Address<br>&nbsp;</td></tr>
</table>

</td><td>

<table border=1 width=400 cellpadding=2 cellspacing=0 style="font:12pt Arial">
<tr><td align=center><b>Please fax all lab results to:
<br>UW Medicine Post Lung Transplant
<br>206-598-3856 (fax)/206-598-5668 (phone)
</td></tr>
</table>

<table border=1 width=400 cellpadding=2 cellspacing=0 style="font:9pt Arial">
<tr><td colspan=4><b>Copies of results should <u>also</u> be faxed to patient's other physicians:</td></tr>
<tr><td width=17% align=right>MD Name:</td><td width=44%>&nbsp;</td><td width=8% align=right>Fax:</td><td>&nbsp;</td>
<tr><td width=17% align=right>MD Name:</td><td width=44%>&nbsp;</td><td width=8% align=right>Fax:</td><td>&nbsp;</td>
</table>

<table border=1 width=400 cellpadding=2 cellspacing=0>
<tr><td style="font:9pt Arial">
<b>PLEASE NOTE:</b> When ordering tests for which Medicare reimbursements will be sought, physicians should only order tests which are medically necessary for diagnosis or treatment of the patient.  Please be aware that Medicare generally does not cover routing screening tests and will only pay for tests that are covered by the program and are reasonable and necessary to treat or diagnose the patient.
</td></tr>
<tr><td align=center style="font:9pt Arial">
<b>All Specimens MUST HAVE AT LEAST TWO PATIENT IDENTIFIERS
<br>to be processed at UWMC.
<br>PLEASE ENCLOSE THIS REQUISITION FORM
<br>with all specimens being sent to UW Medicine for processing.
</td></tr>
</table>

<table border=1 width=400 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td colspan=3 align=center><b>Please Draw Checked Labs ONLY</td></tr>
<tr><td align=center><input type=checkbox name=lab1 value=1 <%If Request("lab1") = 1 Then Response.Write "checked"%>></td><td align=center>1</td><td>Cyclosporine Level (CSA/Neoral/Sandimmune)</td></tr>
<tr><td align=center><input type=checkbox name=lab2 value=2 <%If Request("lab2") = 2 Then Response.Write "checked"%>></td><td align=center>2</td><td>Tacrolimus (FK506/Prograf)</td></tr>
<tr><td align=center><input type=checkbox name=lab3 value=3 <%If Request("lab3") = 3 Then Response.Write "checked"%>></td><td align=center>3</td><td>Sirolimus (Rapamune)</td></tr>
<tr><td align=center><input type=checkbox name=lab4 value=4 <%If Request("lab4") = 4 Then Response.Write "checked"%>></td><td align=center>4</td><td>Voriconazole Level</td></tr>
<tr><td align=center><input type=checkbox name=lab5 value=5 <%If Request("lab5") = 5 Then Response.Write "checked"%>></td><td align=center>5</td><td>Posaconazole Level</td></tr>
<tr><td align=center><input type=checkbox name=lab6 value=6 <%If Request("lab6") = 6 Then Response.Write "checked"%>></td><td align=center>6</td><td>CBC with differential and platelet count</td></tr>
<tr><td align=center><input type=checkbox name=lab7 value=7 <%If Request("lab7") = 7 Then Response.Write "checked"%>></td><td align=center>7</td><td>Basic Metabolic Panel (NA, K, CL, CO2, BUN, Creatinine and Glucose)</td></tr>
<tr><td align=center><input type=checkbox name=lab8 value=8 <%If Request("lab8") = 8 Then Response.Write "checked"%>></td><td align=center>8</td><td>Magnesium, Total Calcium, Phosphate</td></tr>
<tr><td align=center><input type=checkbox name=lab9 value=9 <%If Request("lab9") = 9 Then Response.Write "checked"%>></td><td align=center>9</td><td>Lipid Panel (Cholesterol, HDL, LDL, Triglycerides)</td></tr>
<tr><td align=center><input type=checkbox name=lab10 value=10 <%If Request("lab10") = 10 Then Response.Write "checked"%>></td><td align=center>10</td><td>Hepatic Panel (Albumin, ALK, ALT, AST, Total & Direct Bilirubin, Total Protein)</td></tr>
<tr><td align=center><input type=checkbox name=lab11 value=11 <%If Request("lab11") = 11 Then Response.Write "checked"%>></td><td align=center>11</td><td>OTHER:
<%If Request("btnSubmit") <> "Print Preview" Then
	Response.Write "<input name=othLab type=text size=30 style='font:8pt Arial'></input>"
ElseIf Len(Request("othLab")) > 0 Then
	Response.Write Request("othLab")
End If%>
</td></tr>
<tr><td align=center><input type=checkbox name=lab12 value=12 <%If Request("lab12") = 12 Then Response.Write "checked"%>></td><td align=center>12</td><td>CMV PCR Quantitative<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type=checkbox name=lab12c value="12c" <%If Request("lab12c") = "12c" Then Response.Write "checked"%>>If checked, send to UW Medicine for processing.</td></tr>
</table>

<table border=1 cellpadding=2 cellspacing=0 width=400>
<tr><td>
<table cellpadding=0 cellspacing=0 style="font:9pt Arial">
<tr valign=center><td width=190 align=right><b>Ordering Physician:</td><td><img src="/vbs/lung/images/Lease Signature.jpg"><br>&nbsp;Erika Lease, MD</td></tr>
</table>
</td></tr>
<tr><td align=center style="font:11pt Arial">DIAGNOSIS CODES FOR LUNG TRANSPLANT PATIENTS
<br><br>Status Post Lung Transplant (Z94.2)
<br>Long Term Medication Use (Z79.899)
<br>Other: ________________________
</td></tr>
</table>

</td></tr>
</table>
<p style="page-break-before:always"/>

<table width=800 border=1 cellpadding=4 cellspacing=0 style="font:12pt Arial">
<tr><td bgcolor=lightyellow align=center><font size=+1><b>Please fax results of blood draw to UW Medicine Post Lung Transplant:<br>206-598-3856</td></tr>
<tr><td align=center>
PLEASE ENCLOSE THIS REQUISTION FORM
<br>with all specimens being sent to UW Medicine for processing.
<br><font size=+1><b>All Specimens MUST HAVE AT LEAST TWO PATIENT IDENTIFIERS
<br>(Name, Date of Birth, UW Medicine patient number) to be processed
<br>at University of Washington Medical Center.</b></font>
<br>Please send ALL DRUG LEVEL and VIROLOGY STUDY specimens (tests # 1, 2, 3, 12) "same day" to the UW Medicine (sample should arrive within 24 hours of being drawn).  UW Medicine Courier Service is available in some areas in Western Washington.  Please call the
<br>UW Medicine Courier Service at 206-598-6066 to determine if you are in their service area.
<br>Or samples should be sent via an express mail service to arrive within 24 hours to:
<br><b>UW Medicine - Community Services</b>
<br>Room NW 220 SPS
<br>1959 NE Pacific Street
<br>Seattle, WA 98195
<br>206-598-6224
<br>Utilize your internal lab policy for specimen transportation and billing procedures.
<br><b>Medicare Billing Information</b>
<br>Medicare billing policy prevents us from submitting a Medicare claim for laboratory testing referred to us on hospital inpatients or hospital outpatients.
<br>For these samples, we will bill the sending location.
</td></tr>
</table></p>

<table width=800 border=1 cellpadding=4 cellspacing=0 style="font:11pt Arial">
<tr><td>
<b>Protocol for Cyclosporine, Tacrolimus (FK 506 / Prograf), Sirolimus (Rapamune) trough levels:</b>
<li>Cyclosporine, Tacrolimus and Sirolimus levels must be drawn 11-12 hours after evening dose (generally between 8:00 am- 8:30 am).
<li>Draw a separate 3 mL EDTA tube (purple top) for each test requested.
<br><b>Protocol CMV PCR Quantitative:</b>
<li>Refrigerate specimen.  No dry ice.
<li>Blood specimen must be in 7mL lavender tube.
<li>Spin down and freeze.
</td></tr>
</table></p>

<table width=800 cellpadding=2 cellspacing=0 style="font:12pt Arial">
<tr><td align=center>
<font size=+1><b>UW Medicine Post Lung Transplant Program</b></font>
<br>206-598-5668 (phone)
<br>206-598-3856 (fax)
</td></tr>
</table>

</form></body></html>
<%rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>