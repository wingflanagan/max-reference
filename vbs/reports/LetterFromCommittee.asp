<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					dim objCmd1
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim note
					note= ""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatientCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConference"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")
                    objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then
					
					       
					
					
					%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
				<%  ' *******************************************************************************************************
					'  if the patient is a living kidney donor
					' *******************************************************************************************************	
				if objRS("PatientType")="Donor" and objRS("Organ")<>"Liver"   then%>
				
						<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						
											
						<%If 	objRS("Decision")="Denied"  then%>
						<br>
						<br>On behalf of the University of Washington Transplant Team, we would like to thank you very much for your interest in being a living kidney donor, which is really a gift of life.
						<br>Upon review by the transplant team in selection conference on <%=objRS("Committee")%>, it was determined that you are not a living kidney donor.
						<br>
						<br>Once again, thank you very much for your intention of becoming a living kidney donor. Please call 206-598-8134 Kami Sneddon RN, Transplant Coordinator if you have additional questions. 
											
						<%Elseif objRS("Decision")="Approved Pending" or objRS("Decision")="Deferred" or objRS("Decision")="Approved Pending-Surgeon Talk"  or objRS("Decision")="Surgeon Evaluation" then%>
						<br>
						<br>Your Living Donor Candidacy was reviewed at our Selection Conference on <%=objRS("Committee")%> and based on our selection criteria, you are cleared to proceed with the donation process. The following testing is required to complete your work up as you are not approved to donate at this time. This testing should not be charged to you or your insurance. If you do receive a bill for these tests, please contact the Living Donor Program.
						<br>
						<!-- #include file="pendingItemsDisplay.inc" -->
						<br>
						<br>Priscilla Estrada will be contacting you to schedule these items. Priscilla Estrada can be reached at 206-598-8197. If tests are done outside the University of Washington Medical Center, please fax results to 206-598-8416. 
						<br>After the above is completed your results will be reviewed in selection conference by the team for final clearance as a donor.
						<br>
						<br>We would like to thank you for being interested in becoming a living donor and if you have any questions please contact Kami Sneddon RN at 206-598-8134. 
						
						<%Elseif objRS("Decision")="Approved"  then%>
						<br>
						<br>On behalf of the University of Washington Transplant Team, we would like to thank you very much for your interest in being a living kidney donor, which is really a gift of life.
						<br>
						<br>Upon review by the transplant team on <%=objRS("Committee")%>, it was determined that you are approved as a living kidney donor. 
						<%If len(objRS("TentativeSurgery"))>0 then %>
						Your surgery date is tentatively set for <%=objRS("TentativeSurgery") %>. You will be contacted by Priscilla Estrada to discuss your schedule for donation. 
						<%else %>
						Next step in the process is determining an operation date. You will be contacted by Priscilla Estrada to discuss your plan for donation. 
						<%end if %>
						<br>
						<br>Please be aware that your surgery plan may change or be cancelled at any time due to unforeseen circumstances that may arise.
						<br>
						<br>We thank you for your participation in our Living Donor Program.
						<br>
						<br>Please call 206-598-8134 Kami Sneddon RN, Transplant Coordinator if you have additional questions.
												
						<%End If
						
						%>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>
						The Living Donor Program
						<br>University of Washington Medical Center
						<br>Box 356174
						<br>1959 NE Pacific Street
						<br>Seattle, WA 98195
						<br>206-598-8134
						<br>206-598-8416 - fax
						<br>
						
					<%  ' *******************************************************************************************************
					'  if the organ is Living Liver
					' *******************************************************************************************************	
				elseif objRS("PatientType")="Donor" and objRS("Organ")="Liver"  then
				
				
				            if objRS("ReasonMildPb") then note = note &"<br>-  Any medical or surgical history or condition that may introduce prohibitive risk to the donor (based on the opinion of the evaluating physicians or the donor selection committee members), including, but not limited to, active or incompletely treated malignancy"
					        if objRS("ReasonPsychia") then note = note &"<br>- Any psychiatric or mental illness that is not fully treated or limits participation in medical treatment"
					        if objRS("ReasonAbdSurgery") then note = note &"<br>- Prior living liver donation"
					        if objRS("ReasonWeight") then note = note &"<br>- BMI > 32 kg/m2 (unless the evaluating physicians feels that the BMI inaccurately classifies the donor as obese)"
					        if objRS("ReasonLVolume") then note = note &"<br>- Estimated future liver remnant < 30% of the total liver size"
					        if objRS("ReasonAnatomie") then note = note &"<br>- Insufficient liver mass for the intended recipient or the donor"
					        if objRS("ReasonSteatosis") then note = note &"<br>- Hepatic steatosis: The degree of acceptable steatosis (based on liver biopsy or MRI) depends on the estimated future liver remnant size, but in general, donors with the following degree of steatosis will be excluded<br>a. Right lobe donor > 10%<br>b. Left lobe donor > 20%<br>c. Left lateral segment donor > 25%"
					        if objRS("ReasonHIV") then note = note &"<br>- HIV, HCV RNA, HBsAg, or HBV DNA positive"
					        if objRS("ReasonInfection") then note = note &"<br>- Presence of any potentially transmissible infectious disease that is considered to be prohibitive by the transplant team"
					        if objRS("ReasonAbnLabs") then note = note &"<br>- ZZ, Z-null, null-null, S-null, and untypable alpha-1-antitrypsin phenotypes"
					        if objRS("ReasonCancer") then note = note &"<br>- Active/incompletely treated malignancy or with an insufficient duration of cure/remission (as deemed appropriate by the transplant team)"
					        if objRS("ReasonTreatInf") then note = note &"<br>- Evidence of active, symptomatic infection of any kind (until resolved)"
					        if objRS("ReasonDrug") then note = note &"<br>- Active, untreated, or recent significant alcohol/substance use disorder"
					        if objRS("ReasonSmoking") then note = note &"<br>- Refusal to cease tobacco smoking prior to donation"
					        if objRS("ReasonRefuseBlood") then note = note &"<br>- Refusal to accept a blood product transfusions"
					        if objRS("ReasonMedsCompl") then note = note &"<br>-  Inability to personally understand, actively engage in, and manage the medical evaluation and testing involved in the liver donor evaluation"
					        if objRS("ReasonNonCompl") then note = note &"<br>-  Inability or unwillingness to follow directions outlined by healthcare providers and caregivers. This includes inability or unwillingness to take medications, attend all follow up visits, and complete treatment or studies as prescribed"
					        if objRS("ReasonHomeSupport") then note = note &"<br>-  Lack of reliable, consistent caregivers. This means not having people available during and after the liver liver donation surgery to provide care"
					        if objRS("ReasonCoercion") then note = note &"<br>- Concerns for coercion of the liver donor candidate"
					        if Len(objRS("OtherReason"))>0 then note = note &"<br>- "&objRS("OtherReason") 
					        
					                                        
                                %>
				
					<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
												
				    	<p>
										
						<%If objRS("Decision")="Denied" then %>
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form19">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=8 cols=100 name="txtDenial" >Your case was presented to the Live Liver Donor Committee on <%=objRS("Committee")%>. Based on our selection criteria it was determined that <b>you are not a candidate for donation at our facility.</b> The following issue(s) were identified: </textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						
						<p>
						<br>
									
						
						<%Elseif objRS("Decision")="Approved Pending" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form21">
							<input type="hidden" name="Action" value="Update" ID="Hidden16">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea14">The Live Liver Donor Selection Committee has reviewed your case on <%=objRS("Committee")%>. Based on our selection criteria you are cleared to proceed with the donation process. </b> Before we can proceed the following testing will need to be completed: <%=objRS("ClinicalReport")%>. <br>You will be contacted to schedule these items.<br>After the above is completed your results will be reviewed in selection conference by the team for final evaluation as a potential donor.</textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit6"></form>
						<%end If%>
						
					    <p>
						If you have any questions please feel free to contact your nurse coordinator, Jennifer Boyer, RN  at 206-598-4506.
						<br>
						<br>
							
					    <%Elseif objRS("Decision")="Approved"  then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form7">
							<input type="hidden" name="Action" value="Update" ID="Hidden6">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea6">The Live Liver Donor Selection Committee has reviewed your case on <%=objRS("Committee")%>. Based on our selection criteria a decision was made to <b>accept you for liver donation.</b> You will be contacted by our coordinator to discuss your schedule for donation.  </textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit20"></form>
						<%end If%>
						
					    <p>
						If you have any questions please feel free to contact your nurse coordinator, Jennifer Boyer, RN  at 206-598-4506.
						<br>
						<br>		
						
						<%Elseif objRS("Decision")="Deferred"  then%>
						
						
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form26">
							<input type="hidden" name="Action" value="Update" ID="Hidden21">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea18">The Live Liver Donor Selection Committee has reviewed your medical case on <%=objRS("Committee")%>. Based on our selection criteria, a decision was made to <b>defer</b> your case moving forward towards completing evaluation for donation candidacy. The following issue(s) were identified:  <br><br>In order to complete your donor evaluation you will need <b><u>to complete the following:</u></b> <%=objRS("ClinicalReport")%></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit19"></form>
						<%end If%>
						
						
						<p>Once these items have been completed, your case will be reviewed by the Live Liver Donor Selection Committee. If you have any questions please feel free to contact your nurse coordinator, Jennifer Boyer, RN  at 206-598-4506. 
						<br>
						<br>				
						<%
						
						End If%>
						
						<b>All decisions made by the UW Live Liver Donor Selection Committee are based on our Selection Criteria, a copy of which is included in this mailing.</b>
						<br>
						<br>On behalf of the University of Washington Liver Transplant Team, we thank you very much for your interest in being a live liver donor.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b>Live Liver Donor Selection Committee
						<br>University of Washington Medical Center
						<br>Box 356175
						<br>1959 NE Pacific Street
						<br>Seattle, WA 98195
						<br>206-598-4506
						<br>206-598-5976 - fax</b>
						<br>
						<br>
						
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.</font>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>
							


	<br><p style="page-break-before: always">
	
	<center><font size="+4" style="font-family:Garamond;" >SELECTION CRITERIA</font>
	
	<br>
	<br>
	<b><font size="+2" style="font-family:Garamond;" >ADULT-TO-ADULT LIVE LIVER DONOR</font></b>
	</center>
	<br>
	<i><b><font size="+1">Each potential donor referred for live liver donation undergoes a comprehensive evaluation to search for any medical conditions or otherwise, which might impact the operation or post-operative course. Each candidate is evaluated by a team of hepatologists (liver specialists), transplant surgeons, transplant nurse coordinators, nutritionists, and undergoes psychosocial evaluation. All absolute contraindications and relative contraindications to donation will be assessed during this evaluation.
</font></b></i>
<br>
<br>
<br>
<b><u><font size="+1">EXCLUSION CRITERIA FOR LIVING LIVER DONATION</font></u></b>
<ul>
<li>  Any medical or surgical history or condition that may introduce prohibitive risk to the donor (based on the opinion of the evaluating physicians or the donor selection committee members), including, but not limited to, active or incompletely treated malignancy.
<li>    Any psychiatric or mental illness that is not fully treated or limits participation in medical treatment 
<li>    Prior living liver donation
<li>    BMI > 32 kg/m2 (unless the evaluating physicians feels that the BMI inaccurately classifies the donor as obese) 
<li>    Estimated future liver remnant < 30% of the total liver size 
<li>    Insufficient liver mass for the intended recipient or the donor 
<li>    Hepatic steatosis: The degree of acceptable steatosis (based on liver biopsy or MRI) depends on the estimated future liver remnant size, but in general, donors with the following degree of steatosis will be excluded:
<br>    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;a. Right lobe donor > 10%
<br>    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;b. Left lobe donor > 20%
<br>    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;c. Left lateral segment donor > 25%
<li>    HIV, HCV RNA, HBsAg, or HBV DNA positive
<li>    Presence of any potentially transmissible infectious disease that is considered to be prohibitive by the transplant team. 
<li> ZZ, Z-null, null-null, S-null, and untypable alpha-1-antitrypsin phenotypes
<li> Active/incompletely treated malignancy or with an insufficient duration of cure/remission (as deemed appropriate by the transplant team).
<li> Evidence of active, symptomatic infection of any kind (until resolved). 
<li> Active, untreated, or recent significant alcohol/substance use disorder
<li> Refusal to cease tobacco smoking prior to donation
<li> Refusal to accept a blood product transfusions 
<li> Inability to personally understand, actively engage in, and manage the medical evaluation and testing involved in the liver donor evaluation
<li> Inability or unwillingness to follow directions outlined by healthcare providers and caregivers.  This includes inability or unwillingness to take medications, attend all follow up visits, and complete treatment or studies as prescribed
<li> Lack of reliable, consistent caregivers.  This means not having people available during and after the liver liver donation surgery to provide care
<li> Concerns for coercion of the liver donor candidate 
</ul>
<br>

			
						
						
									
				<%  ' *******************************************************************************************************
					'  if the organ is Liver
					' *******************************************************************************************************	
				elseif objRS("Organ")="Liver"  then%>
				
					<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3%>
								
					<p>
					<%						
						If 	objRS("Decision")="Denied" and objRS("DenyOption")="Can be re-referred if issues resolved"  then%>
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" ID="Hidden1">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea1">Your case was presented to the Liver Transplant Committee on <%=objRS("Committee")%>. Based on our selection criteria a decision was made that <b>you are not a transplant candidate at our facility at this time.</b> Upon careful review of your medical record, the following items will need to be completed before you can be re-referred to evaluate you as a transplant candidate. <%=objRS("OtherReason")%></textarea>	
							
						<%end If%>
						
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit18"></form>	
						<%end if %>
						<b>If you are able to complete/resolve the above noted items, your physician can re-refer you to the liver transplant program.</b> At that point, you would be scheduled to see a Transplant Social Worker to review your progress before a medical work-up would be initiated.
						Other recommendations may be made at that point. If you have any questions please feel free to contact the transplant program. 

						<%ElseIf objRS("Decision")="Denied" then %>
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=8 cols=100 name="txtDenial" >Your case was presented to the Liver Transplant Committee on <%=objRS("Committee")%>. Based on our selection criteria it was determined that <b>you are not a transplant candidate at our facility.</b> The following issues were identified: <%=objRS("OtherReason")%>

Your case was presented to the Liver Transplant Committee on <%=objRS("Committee")%>. Based on an extensive review of your medical records and our selection criteria, we regret to inform you that you are <b>not a transplant candidate at our facility</b>. The multiple medical issues identified include: <%=objRS("OtherReason")%></textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit17"></form>	
						<%end if %>
						
						<%end if %>
						<br>
						<%if objRS("PatientType")<>"Donor" then%>
						Please know that there are other transplant centers in the United States available to you. Please contact us if you would like your medical records sent to other transplant centers. 
						<br><br>We recommend that you continue to see your primary care provider with regular follow-ups every 6 months including abdominal CT scans to screen for hepatocellular carcinoma. Please do not hesitate to contact us with any questions or concerns.
						<%end If%>
						
						<%ElseIf objRS("Decision")="Termination of eval" then %>
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form18">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=6 cols=100 name="txtDenial" >The Liver Transplant Selection Committee discussed your case on <%=objRS("Committee")%> as it has come to our attention that you are no longer interested in pursuing liver transplantation at our center. <b>Your transplant evaluation was therefore terminated. Your primary care physician can re-refer you if you decide to proceed with this process.</b></textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit4"></form>	
						<%end if %>
						<%end if %>
						
						<%if objRS("PatientType")<>"Donor" then%>
						We recommend that you continue to follow-up with your primary care provider with routine office visits and imaging of your liver every 6 months. When your primary care physician determines you could benefit from liver transplantation, please have him refer you to a local program. You can call our office at any time to have your records sent to another program of your choice.
						 <br>
						 <br>If you have any questions please feel free to contact your coordinator at <%=objRS("Phone")%>.
						<%end If%>
						
						<%Elseif objRS("Decision")="Approved" or objRS("Decision")="Approved Pending" or objRS("Decision")="Approved Pending-Timing" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form5">
							<input type="hidden" name="Action" value="Update" ID="Hidden4">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea4">The Liver Transplant Selection Committee has reviewed your case on <%=objRS("Committee")%>. Based on our selection criteria a decision was made to <b>accept you for liver transplant candidacy.</b> Before we can place your name on the active waiting list, the following items will need to be completed<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days"%> <%=objRS("ItemsPending")%>. Once these items have been completed, we can proceed towards putting you on the list for transplant.</textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit7"></form>	
						<%end if %>
						
						<%end If%>
						If you have any questions please feel free to contact your coordinator at <%=objRS("Phone")%>. 
						
						
						<%Elseif objRS("Decision")="Approved Med WU" or objRS("Decision")="Proceed with Med WU" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form8">
							<input type="hidden" name="Action" value="Update" ID="Hidden7">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea5">The Liver Transplant Selection Committee has reviewed your case on <%=objRS("Committee")%>. A decision was made to begin the medical portion of the evaluation.  You will receive a packet with information regarding some medical testing you will need to complete with your primary care provider.  In addition,  our team will contact you to schedule additional appointments at the University of Washington to better evaluate your current health status.</textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit15"></form>	
						<%end if %>
						<%end If%>
						If you have any questions please feel free to contact your nurse coordinator at <%=objRS("Phone")%>. 
						
						<%Elseif objRS("Decision")="Discussed" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form17">
							<input type="hidden" name="Action" value="Update" ID="Hidden15">
							<textarea rows=15 cols=100 name="txtDenial" ID="Textarea13">The Liver Transplant Selection Committee has preliminarily reviewed your case on <%=objRS("Committee")%>. The committee has decided that in addition to the testing you are currently going through, the following items will need to be completed<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days"%>:
							
The Liver Transplant Selection Committee has preliminarily reviewed your case on <%=objRS("Committee")%>. In the event you would like to pursue liver transplant candidacy in the future, the following items would need to be completed prior to referral to our program:							
							
The Liver Transplant Selection Committee has preliminarily reviewed your case on <%=objRS("Committee")%>. While it is our hope you will maintain medical stability and never require a liver transplant, your history of alcohol abuse is very concerning. In the event your medical status changes and you need to proceed with a transplant evaluation, the following requirements will need to be completed prior to your acceptance for candidacy:							
							</textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit3"></form>	
						<%end if %>
						<%end If%>
						If you have any questions please feel free to contact your nurse coordinator at <%=objRS("Phone")%>. 


						<%Elseif objRS("Decision")="Approved Pending-Pre"  then%>
						
						
						<%If Request.Form("Action") = "Update" Then%>
						Your medical case was presented to the Liver Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic liver transplantation pending appropriate timing for transplant.</b>
						Until your liver disease progresses and are closer to liver transplantation, we will continue to follow your liver disease in our Pre-Liver Transplant Clinic. Your MELD score today is <%=Request.Form("txtMELD")%>.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your liver disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <%=Request.Form("txtMonth")%>. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Liver Transplant Team.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator at <%=objRS("Phone")%> with any questions or concerns.

						
							
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form6">
							<input type="hidden" name="Action" value="Update" ID="Hidden5">
							Your medical case was presented to the Liver Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic liver transplantation pending appropriate timing for transplant.</b>Until your liver disease progresses and are closer to liver transplantation, we will continue to follow your liver disease in our Pre-Liver Transplant Clinic. Your MELD score today is <input type=text name=txtMELD  size=3 ID="Text1">.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your liver disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <input type=text name=txtMonth  size=3 >. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Liver Transplant Team.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator at <%=objRS("Phone")%> with any questions or concerns.

							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit5"></form>
						<%end If%>
						
						
						
						<%Elseif objRS("Decision")="Deferred"  then%>
						
						<%if objRS("ReasonPsychSo") then%>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form4">
							<input type="hidden" name="Action" value="Update" ID="Hidden3">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea3">The Liver Transplant Selection Committee has reviewed your medical case on <%=objRS("Committee")%> and decided to defer your work-up for liver transplant candidacy at the University of Washington Medical Center. Should you desire to pursue transplant candidacy and would like to proceed with transplant work-up, you will need to attend to the following matters within the next <%=objRS("DeferredDays")%> days: <%=objRS("SWComments")%></textarea>	
							
						<%end If%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit16"></form>	
						<%end if %>
						<%if objRS("PatientType")<>"Donor" then%>
						Once you have attended to the above-noted issues, your case may be reviewed with the transplant committee. If you comply with the stated issues, you may continue with the work-up process. If you return for
						medical work-up for transplant candidacy, you will be scheduled with your designated Social Worker for follow-up.
						<br><br>If you have questions or need assistance with obtaining resources, please contact your Nurse Coordinator or Social Worker at <%=objRS("Phone")%>. 
                        <%Else %>
						  Once you have attended to the above-noted issues, your case may be reviewed with the transplant committee. If you comply with the stated issues, you may continue with the work-up process. If you return for
						medical work-up for living donor candidacy, you will be scheduled with your designated Social Worker for follow-up.
						<br><br>If you have questions or need assistance with obtaining resources, please contact your Nurse Coordinator or Social Worker at <%=objRS("Phone")%>. 
                         
						<%End IF %>    		
						<%else%>
						
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form3">
							<input type="hidden" name="Action" value="Update" ID="Hidden2">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea2">The Liver Transplant Selection Committee has reviewed your medical case on <%=objRS("Committee")%>. Based on our selection criteria a decision was made to <b>defer</b> your case moving forward towards completing evaluation for transplant candidacy. In order to complete your transplant evaluation you will need <b><u>to complete the following<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days of receipt of this letter"%>:</u></b> <%=objRS("OtherReason")%></textarea>	
							
						<%end If%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit2"></form>	
						<%end if %>
						<br>Once these items have been completed, your case will be reviewed by the Liver Transplant Selection Committee. If you have any questions please feel free to contact your transplant coordinator at <%=objRS("Phone")%>. 
											
						<%End IF
						
						End If
						
						objRS1.Close
						Set objRS1 = Nothing%>
						<%if objRS("LiveLiverDonorCandidate")="Yes" then%>
						<ul>
						<li><b>Potential Live Donor Liver Transplant Candidate:</b>
						The UW Liver Transplant Team has determined that you are currently a candidate for consideration of live donor liver transplant surgery.  This will not affect your candidacy for deceased donor liver transplant.  National data demonstrate that recipient outcomes for deceased donor and live donor liver transplant surgery are very comparable.  Live donor liver transplant allows a very healthy person who is close to you, to volunteer to donate part of their liver to you.  Ideally, this allows transplant surgery to occur earlier in your liver disease course, before you get too sick with your liver disease.  Live donor liver transplant can also reduce the prolonged waiting times that are often associated with waiting for a deceased donor liver on the transplant waiting list.
						<br />
						<br />It is important to keep in mind that live donor liver transplant surgery is not the best option for everyone.  Changes in your medical status over time could also adversely impact the suitability of live donor liver transplant surgery for you.  Rest assured that the UW Liver Transplant Team is committed to providing you with the best and safest care.  We will let you know if, at any point, we feel that you would be best served by receiving a deceased donor liver transplant, rather than considering a live donor liver transplant. 
						<br />
						<br />If you identify someone with whom you have a close relationship who is interested being a potential live liver donor for you, please ask that person to contact our Independent Living Donor Advocate, Kay Zeiss, directly to learn more about the process:  206-598-3873. 
						</li></ul>
						<%end if %>
						<p>
						<br><b>All decisions made by the UW Liver Transplant Selection Committee are based on our Selection Criteria, a copy of which is included in this mailing.</b>
						<br>
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b>Liver Transplant Selection Committee
						<br>University of Washington Medical Center
						<br>Liver Transplant Program</b>
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.</font>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>
							
				<br><p style="page-break-before: always">
			
					
<font size=+3><b>OPTN </font>
<br><font size=+2><center>The Organ Procurement and Transplantation Network
<br>Toll-free patient services line:
<br>Your resource for organ transplant information</center></b></font>

<br>If you have a question regarding your own medical care, you always should call your transplant hospital first. However, for general organ transplant-related information, you can call the Organ Procurement and Transplantation Network (OPTN) toll-free patient services line at <b>1-888-894-6361</b>. Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family members, can call this number to:
<br>
<br><li>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.
<br><li>Get a free patient information kit with helpful booklets, waiting list and transplant information, and a list of all transplant hospitals.
<br><li>Ask questions about the OPTN website (<u>https://optn.transplant.hrsa.gov/</u>), the United Network for Organ Sharings (UNOS) website (<u>https://unos.org/</u>), or the UNOS website for living donors and transplant recipients. (<u>https://www.transplantliving.org/</u>).
<br><li>Learn how the OPTN can help you.
<br><li>Talk about any concerns that you may have with a transplant hospital.
<br />
<br>The nation's transplant system, the OPTN, is managed under federal contract by the United Network for Organ Sharing (UNOS), which is a non-profit charitable organization. The OPTN helps create and define organ sharing policies that make the best use of donated organs. This process continuously evaluating new advances and discoveries so policies can be adapted to best serve patients waiting for transplants. To do so, the OPTN works closely with transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public. All transplant programs and organ procurement organizations throughout the country are OPTN members and are obligated to follow the policies the OPTN creates for allocating organs.
<br />
<br>The OPTN also is responsible for:
<br />
<br><li>Providing educational material for patients, the public, and professionals.
<br><li>Raising awareness of the need for donated organs and tissue.
<br><li>Coordinating organ procurement, matching, and placement.
<br><li>Collecting information about every organ transplant and donation that occurs in theUnited States.
<br />
<br><i><b>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical care including medical records, work-up progress, and test results.</b></i>
<br />
<br>We are not your transplant hospital, and our staff will not be able to answer questions about your case, so please keep your transplant hospital's phone number handy.
<br />
<br>However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our toll-free patient services line at <b>1-888- 894-6361</b>.


<%if not objRS("PatientType")="Donor" then%>

	<br><p style="page-break-before: always">
	<br />
	<center><font size="+3" style="font-family:Garamond;" >SELECTION CRITERIA</font>
	
	<br>
	<br>
	<b><font size="+1" style="font-family:Garamond;" >LIVER TRANSPLANT RECIPIENT</font></b>
	</center>
	<br><br />
	<i><b><font size="-1">Each patient referred for transplantation undergoes a comprehensive evaluation to determine the cause and stage of liver disease as well as to search for any medical conditions which might impact the transplant operation or post-operative course. Each patient is evaluated by a team of hepatologists (liver specialists), transplant surgeons, transplant nurse coordinators, nutritionists, and undergoes psychosocial evaluation. Some patients have cardiology, endocrine, pulmonary, psychiatric, infectious disease specialties, or nephrology consults prior to transplantation. Patient selection criteria must ensure fair and non-discriminating distribution of organs. These criteria do not exclude groups of individuals based on factors such as race, ethnicity, disability, religion, national origin, gender or sexual orientation. All absolute contraindications and relative contraindications to transplant will be assessed during this evaluation.</font></b></i>
<br>
<br><br />
<b><u><font size="-1">Indications for Liver Transplant:</font></u></b>
<ul>
<li style="font-size:11px">Irreversible liver failure</li>
<li style="font-size:11px">Patients with hepatocellular carcinoma (HCC) are potential candidates for liver transplant if they have tumor burden within transplant criteria and absence of vascular invasion or extrahepatic disease.  Selected patients with other hepatic malignancy are candidates for transplant, including patients with fibrolamellar hepatocellular carcinoma or hepatic epithelioid hemangioendothelioma, patients with cholangiocarcinoma meeting inclusion criteria per UW protocol, and select patients with metastatic carcinoid tumors.</li>
<li style="font-size:11px">Metabolic or genetic disorder that requires liver transplantation for cure.</li>
</ul>

<font size="-1">In addition,
<ul>
<li style="font-size:11px">Patients must have an adequate nutritional status and appropriate physical conditioning to tolerate the transplant process.</li>
<li style="font-size:11px">Patients must be willing to provide consent to accept blood products.</li>
<li style="font-size:11px">Patients who reside > 2 hours away must have the ability to relocate to the greater Seattle area for at least 3 months after the transplant for ongoing care.</li>
<li style="font-size:11px">Patient must have reliable, consistent caregivers.  This means having people available before and after transplant to provide care.  Caregivers will need to be available 24 hours a day to help with many tasks, including helping drive to and from appointments, helping with house care needs, assisting with medication and medical care, and being available to assist if the patient becomes ill.</li>
<li style="font-size:11px">Patients must have adequate insurance to cover the transplant evaluation, pre-transplant care, liver transplant, and post-transplant care including medications.</li>
</ul>

<b><u>Relative Contraindications for Liver Transplant:</u></b>
<ul>
<li style="font-size:11px">Acute or chronic infection that requires ongoing treatment.</li>
<li style="font-size:11px">Decubitus ulcers/bed sores.</li>
<li style="font-size:11px">Cardiovascular and/or pulmonary disease requiring treatment, such as coronary artery disease.  If treatment is necessary to be considered for transplant, a follow-up period will be required to ensure treatment has been successful before proceeding with liver transplant.</li>
<li style="font-size:11px">Malignancy other than primary liver cancer.  Determination of transplant candidacy for patients with a history of prior non-liver cancer must be individualized based on the patient's oncologic history, histology and treatment response.</li>
<li style="font-size:11px">Presence of active, treatable mental illness. Mental illness must be well controlled and there must be a treatment plan that includes routine psychology or psychiatry follow-up.  Patients with mental health issues must have a good social support system.</li>
<li style="font-size:11px">Malnutrition with BMI < 18, but with adequate functional status and potential for nutritional rehabilitation.</li>
<li style="font-size:11px">Body Mass Index (BMI) > 40, but with limited past medical or surgical history. Patients will need to continue to achieve weight loss in order to maintain candidacy for liver transplant.</li>
<li style="font-size:11px">Limited mobility or inability to move and or walk, this includes the inability to participate in physical therapy as directed.</li>
<li style="font-size:11px">Significant history of substance abuse but adequate duration of sobriety, and potential for rehabilitation with chemical dependency treatment.</li>
<li style="font-size:11px">Limited care support. Patients will need to continue to identify appropriate caregivers. Liver transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs.</li>
</ul>

<b><u>Absolute Contraindications for Liver Transplant:</u></b>
<ul>
<li style="font-size:11px">Chronic, untreatable infection</li>
<li style="font-size:11px">Severe pulmonary and/or cardiovascular disease</li>
<li style="font-size:11px">Severe malnutrition including a BMI less than 18 with associated frailty.</li>
<li style="font-size:11px">Morbid obesity, defined as BMI>40, with coexisting medical comorbidities and/or prior abdominal surgery.</li>
<li style="font-size:11px">Refusal of blood products.</li>
<li style="font-size:11px">HIV infection not meeting the current HIV positive liver transplant protocol.</li>
<li style="font-size:11px">Liver cancer (hepatocellular carcinoma) beyond transplant criteria.</li>
<li style="font-size:11px">Malignancy or history of malignancy with a prohibitively high risk of cancer recurrence after liver transplant.</li>
<li style="font-size:11px">Mental illness that is refractory to treatment/medication, or with a pervasive history of non-compliance with mental health treatment.</li>
<li style="font-size:11px">Illegal drug use within the past six months.</li>
<li style="font-size:11px">Alcohol use within the past six months. <i>Select patients who have successfully engaged in chemical dependency treatment, have insight into their alcohol use disorder, have robust social support and lack of untreated psychiatric disease can be considered for listing prior to six months of alcohol abstinence</i>.</li>
<li style="font-size:11px">Failure to discontinue use of tobacco and/or marijuana if required by the transplant selection committee based on the patient's medical, psychiatric, and/or substance use history.</li>
<li style="font-size:11px">Patients must not have an excessive risk of drug or alcohol recidivism based on substance abuse history and formal chemical dependency evaluation.</li>
<li style="font-size:11px">Inability to personally understand and manage, or have someone help manage, the medical treatments that are needed to be a successful transplant patient. Transplant is a treatment, not a cure, and requires taking medications for life, regular blood tests and doctor visits.</li>
<li style="font-size:11px">Inability or unwillingness to follow directions outlined by health care providers and caregivers.  This includes the inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed.  Ability and willingness to participate in care is determined in large part by adherence to medical recommendations prior to and during the evaluation for liver transplant.</li>
<li style="font-size:11px">Lack of reliable, consistent caregivers.  This means not having people available before and after transplant to provide care.  Caregivers will need to be available 24 hours a day to help with many tasks, including helping drive to and from appointments, helping with house care needs, assisting with medication and medical care, and being available to assist if the patient becomes ill.  Liver transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs.</li>
<li style="font-size:11px">Inability to relocate to the greater Seattle area for at least 3 months after the transplant for ongoing care, for those patients who reside > 2 hours away.</li>
<li style="font-size:11px">Inadequate insurance to cover the evaluation, pre-transplant care, liver transplant, and post-transplant care including medications.</li>

</ul>
	<%end if %>			
							
				<%  ' *******************************************************************************************************
					'  if the organ is Intestine
					' *******************************************************************************************************	
				elseif objRS("Organ")="Intestine"   then%>
				
					<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3%>
								
					<p>
					<%						
						If 	objRS("Decision")="Denied" and objRS("DenyOption")="Can be re-referred if issues resolved"  then%>
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form9">
							<input type="hidden" name="Action" value="Update" ID="Hidden8">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea7">Your case was presented to the Intestine Transplant Committee on <%=objRS("Committee")%>. Based on our selection criteria a decision was made that <b>you are not a transplant candidate at our facility at this time.</b> Upon careful review of your medical record, the following items will need to be completed before you can be evaluated as a transplant candidate. <%=objRS("OtherReason")%></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit8"></form>
						<%end If%>
						
						<!-- #include file="pendingItemsDisplay.inc" -->
						<p>
						<b>If you are able to complete/resolve the above noted items, your physician can re-refer you one more time.</b> At that point, you would be scheduled to see a Transplant Social Worker to review your progress before a medical work-up would be initiated.
						Other recommendations may be made at that point. If you have any questions please feel free to contact the transplant program. 

						<%ElseIf objRS("Decision")="Denied" then %>
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form10">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=6 cols=100 name="txtDenial" >Your case was presented to the Intestine Transplant Committee on <%=objRS("Committee")%>. Based on our selection criteria it was determined that <b>you are not a transplant candidate at our facility.</b> The following issues were identified: <%=objRS("OtherReason")%></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ></form>
						<%end If%>
						<br>
						Please know that there are other transplant centers in the United States available to you. Please contact us if you would like your medical records sent to other transplant centers. 
						<br><br>We recommend that you continue to see your primary care provider with regular follow-ups every 6 months including abdominal CT scans to screen for hepatocellular carcinoma. Please do not hesitate to contact us with any questions or concerns.
						
						<%Elseif objRS("Decision")="Approved" or objRS("Decision")="Approved Pending" or objRS("Decision")="Approved Pending-Surgeon Talk" or objRS("Decision")="Surgeon Evaluation" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form11">
							<input type="hidden" name="Action" value="Update" ID="Hidden9">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea8">The Intestine Transplant Selection Committee has reviewed your case on <%=objRS("Committee")%>. Based on our selection criteria a decision was made to <b>accept you for Intestine transplant candidacy.</b> Before we can place your name on the active waiting list, the following items will need to be completed<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days"%>: <%=objRS("ItemsPending")%></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit9"></form>
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplay.inc" -->
						
						<p>
						
						<%end If%>
						If you have any questions please feel free to contact your nurse coordinator, Jennifer Boyer, RN at 206-598-4506. 
						
						
						<%Elseif objRS("Decision")="Approved Med WU" or objRS("Decision")="Proceed with Med WU" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form12">
							<input type="hidden" name="Action" value="Update" ID="Hidden10">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea9">The Intestine Transplant Selection Committee has reviewed your case on <%=objRS("Committee")%>. A decision was made to begin the medical portion of the evaluation.  You will receive a packet with information regarding some medical testing you will need to complete with your primary care provider.  In addition,  our team will contact you to schedule additional appointments at the University of Washington to better evaluate your current health status.</textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit10"></form>
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplay.inc" -->
						
						<p>
						<%end If%>
						If you have any questions please feel free to contact your coordinator. 
						
						


						<%Elseif objRS("Decision")="Approved Pending-Pre"  then%>
						
						
						<%If Request.Form("Action") = "Update" Then%>
						Your medical case was presented to the Intestine Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic Intestine transplantation pending appropriate timing for transplant.</b>
						Until your Intestine disease progresses and are closer to Intestine transplantation, we will continue to follow your Intestine disease in our Pre-Intestine Transplant Clinic. Your MELD score today is <%=Request.Form("txtMELD")%>.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your Intestine disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <%=Request.Form("txtMonth")%>. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Intestine Transplant Team.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, at <%=objRS("Phone")%> with any questions or concerns.

						
							
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form13">
							<input type="hidden" name="Action" value="Update" ID="Hidden11">
							Your medical case was presented to the Intestine Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic Intestine transplantation pending appropriate timing for transplant.</b>Until your Intestine disease progresses and are closer to Intestine transplantation, we will continue to follow your Intestine disease in our Pre-Intestine Transplant Clinic. Your MELD score today is <input type=text name=txtMELD  size=3 ID="Text2">.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your Intestine disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <input type=text name=txtMonth  size=3 >. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Intestine Transplant Team.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, at <%=objRS("Phone")%> with any questions or concerns.

							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit11"></form>
						<%end If%>
						
						<%Elseif objRS("Decision")="Approved Pending-Timing"  then%>
						Your medical case was presented to the Intestine Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic Intestine transplantation pending appropriate timing for transplantation.</b>
						Until your Intestine disease progresses and are closer to Intestine transplantation, we will follow your Intestine disease in our Transplant Clinic.
						<br>
						<br>As we follow you in our Low MELD Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer). Any additional testing will be
						discussed with you. Please be assured that if, and when, your Intestine disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form14">
							<input type="hidden" name="Action" value="Update" ID="Hidden12">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea10"></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit12"></form>
						<%end If%>
						
						We will be contacting you to schedule that appointment in the near future. If you have any immediate concerns or questions regarding this, please feel free to contact the Intestine Transplant Team.
						
						
						
						
						<%Elseif objRS("Decision")="Deferred"  then%>
						
						<%if objRS("ReasonPsychSo") then%>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form15">
							<input type="hidden" name="Action" value="Update" ID="Hidden13">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea11">The Intestine Transplant Selection Committee has reviewed your medical case on <%=objRS("Committee")%> and decided to defer your work-up for Intestine transplant candidacy at the University of Washington Medical Center. Should you desire to pursue transplant candidacy and would like to proceed with transplant work-up, you will need to attend to the following matters within the next <%=objRS("DeferredDays")%> days: <%=objRS("SWComments")%></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit13"></form>
						<%end If%>
						<!-- #include file="pendingItemsDisplay.inc" -->
						<p>
						Once you have attended to the above-noted issues, your case may be reviewed with the transplant committee. If you comply with the stated issues, you may continue with the work-up process. If you return for
						medical work-up for transplant candidacy, you will be scheduled with your designated Social Worker for follow-up.
						<br><br>If you have questions or need assistance with obtaining resources, please contact your Nurse Coordinator or Social Worker. 

								
						<%else%>
						
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form16">
							<input type="hidden" name="Action" value="Update" ID="Hidden14">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea12">The Intestine Transplant Selection Committee has reviewed your medical case on <%=objRS("Committee")%>. Based on our selection criteria a decision was made to <b>defer</b> your case moving forward towards completing evaluation for transplant candidacy. In order to complete your transplant evaluation you will need to complete the following<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days of receipt of this letter"%>: <%=objRS("OtherReason")%></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit14"></form>
						<%end If%>
						<!-- #include file="pendingItemsDisplay.inc" -->
						<p>
						Once these items have been completed, your case will be reviewed by the Intestine Transplant Selection Committee. If you have any questions please feel free to contact your transplant coordinator. 
												
						<%End IF
						
						End If
						
						objRS1.Close
						Set objRS1 = Nothing%>
						<br>
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b>Intestine Transplant Selection Committee
						<br>University of Washington Medical Center
						<br>Intestine Transplant Program</b>
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a Intestine transplant coordinator.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.</font>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>	
							
				<br><p style="page-break-before: always">
			
<font size=+3><b>OPTN </font>
<br><font size=+2><center>The Organ Procurement and Transplantation Network
<br>Toll-free patient services line:
<br>Your resource for organ transplant information</center></b></font>

<br>If you have a question regarding your own medical care, you always should call your transplant hospital first. However, for general organ transplant-related information, you can call the Organ Procurement and Transplantation Network (OPTN) toll-free patient services line at <b>1-888-894-6361</b>. Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family members, can call this number to:
<br>
<br><li>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.
<br><li>Get a free patient information kit with helpful booklets, waiting list and transplant information, and a list of all transplant hospitals.
<br><li>Ask questions about the OPTN website (<u>https://optn.transplant.hrsa.gov/</u>), the United Network for Organ Sharings (UNOS) website (<u>https://unos.org/</u>), or the UNOS website for living donors and transplant recipients. (<u>https://www.transplantliving.org/</u>).
<br><li>Learn how the OPTN can help you.
<br><li>Talk about any concerns that you may have with a transplant hospital.
<br />
<br>The nation's transplant system, the OPTN, is managed under federal contract by the United Network for Organ Sharing (UNOS), which is a non-profit charitable organization. The OPTN helps create and define organ sharing policies that make the best use of donated organs. This process continuously evaluating new advances and discoveries so policies can be adapted to best serve patients waiting for transplants. To do so, the OPTN works closely with transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public. All transplant programs and organ procurement organizations throughout the country are OPTN members and are obligated to follow the policies the OPTN creates for allocating organs.
<br />
<br>The OPTN also is responsible for:
<br />
<br><li>Providing educational material for patients, the public, and professionals.
<br><li>Raising awareness of the need for donated organs and tissue.
<br><li>Coordinating organ procurement, matching, and placement.
<br><li>Collecting information about every organ transplant and donation that occurs in theUnited States.
<br />
<br><i><b>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical care including medical records, work-up progress, and test results.</b></i>
<br />
<br>We are not your transplant hospital, and our staff will not be able to answer questions about your case, so please keep your transplant hospital's phone number handy.
<br />
<br>However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our toll-free patient services line at <b>1-888- 894-6361</b>.
	

<br><p style="page-break-before: always">
	<br />
	<center><font size="+3" style="font-family:Garamond;" >SELECTION CRITERIA</font>
	
	<br>
	<br>
	<b><font size="+1" style="font-family:Garamond;" >INTESTINE TRANSPLANT RECIPIENT</font></b>
	</center>
	<br><br />
	<i><b><font size="-1">Each patient referred for transplantation undergoes a comprehensive evaluation to determine the cause and stage of intestine disease as well as to search for any medical conditions which might impact the transplant operation or post-operative course. Each patient is evaluated by a team of hepatologists / gastroenterologists (liver and intestine specialists), transplant surgeons, infectious disease specialists, and pulmonary physicians. Selected patients have cardiology, endocrine, or nephrology consults prior to transplantation. All contraindications and relative contraindications to transplant will be assessed during this evaluation. Patient selection criteria must ensure fair and non-discriminating distribution of organs. These criteria do not exclude groups of individuals based on factors such as race, ethnicity, disability, religion, national origin, gender or sexual orientation. To be a candidate for an intestine transplant, you must meet the following criteria:</font></b></i>
<br>
<br><br />
<b><u><font size="-1">Indications for Intestine Transplant:</font></u></b>
<ul>
<li style="font-size:11px">Have irreversible Intestinal failure</li>
<li style="font-size:11px">Liver Failure in the setting of complete thrombosis of splanchnic venous system.</li>
</ul>

<font size="-1">In addition,
<ul>
<li style="font-size:11px">Patients must have an adequate nutritional status and appropriate physical conditioning to tolerate the transplant process.</li>
<li style="font-size:11px">Patients must be willing to provide consent to accept blood products.</li>
<li style="font-size:11px">Patients who reside > 2 hours away must have the ability to relocate to the greater Seattle area for at least 3 months after the transplant for ongoing care.</li>
<li style="font-size:11px">Patient must have reliable, consistent caregivers.  This means having people available before and after transplant to provide care.  Caregivers will need to be available 24 hours a day to help with many tasks, including helping drive to and from appointments, helping with house care needs, assisting with medication and medical care, and being available to assist if the patient becomes ill.</li>
<li style="font-size:11px">Patients must have adequate insurance to cover the transplant evaluation, pre-transplant care, transplant, and post-transplant care including medications.</li>
</ul>

<b><u>Relative Contraindications for Intestine Transplant:</u></b>
<ul>
<li style="font-size:11px">Acute or chronic infection that requires ongoing treatment.</li>
<li style="font-size:11px">Decubitus ulcers/bed sores.</li>
<li style="font-size:11px">Cardiovascular disease requiring treatment, such as coronary artery disease.  If treatment is necessary to be considered for transplant, a follow-up period will be required to ensure treatment has been successful before proceeding with transplant.</li>
<li style="font-size:11px">Malignancy other than primary liver cancer.  Determination of transplant candidacy for patients with a history of prior non-liver cancer must be individualized based on the patient's oncologic history, histology and treatment response.</li>
<li style="font-size:11px">Presence of active, treatable mental illness. Mental illness must be well controlled and there must be a treatment plan that includes routine psychology or psychiatry follow-up.  Patients with mental health issues must have a good social support system.</li>
<li style="font-size:11px">Body Mass Index (BMI) > 40. Select patients with a BMI>40 who have limited past medical or surgical history may qualify for consideration of transplant candidacy. Patients will need to continue to achieve weight loss in order to maintain candidacy for transplant.</li>
<li style="font-size:11px">Limited mobility or inability to move and or walk, this includes the inability to participate in physical therapy as directed.</li>
<li style="font-size:11px">Significant history of substance abuse but adequate duration of sobriety, and potential for rehabilitation with chemical dependency treatment.</li>
<li style="font-size:11px">Limited care support. Patients will need to continue to identify appropriate caregivers. Transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs.</li>
</ul>

<b><u>Absolute Contraindications for Intestine Transplant:</u></b>
<ul>
<li style="font-size:11px">Chronic, untreatable infection</li>
<li style="font-size:11px">Severe pulmonary and/or cardiovascular disease</li>
<li style="font-size:11px">Severe malnutrition including a BMI less than 18.</li>
<li style="font-size:11px">Severe obesity, defined as BMI>40, with medical comorbidities and/or prior abdominal surgery.</li>
<li style="font-size:11px">Refusal of blood products.</li>
<li style="font-size:11px">HIV infection.</li>
<li style="font-size:11px">Malignancy or history of malignancy with a prohibitively high risk of cancer recurrence after transplant.</li>
<li style="font-size:11px">Mental illness that is refractory to treatment/medication, or with a pervasive history of non-compliance with mental health treatment.</li>
<li style="font-size:11px">Active illegal drug use, and/or active alcohol use within the past six months.</li>
<li style="font-size:11px">Failure to discontinue use of marijuana</li>
<li style="font-size:11px">Patients must not have an excessive risk of drug or alcohol recidivism based on substance abuse history and formal chemical dependency evaluation.</li>
<li style="font-size:11px">Inability to personally understand and manage, or have someone help manage, the medical treatments that are needed to be a successful transplant patient. Transplant is a treatment, not a cure, and requires taking medications for life, regular blood tests and doctor visits.</li>
<li style="font-size:11px">Inability or unwillingness to follow directions outlined by health care providers and caregivers.  This includes the inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed.  Ability and willingness to participate in care is determined in large part by adherence to medical recommendations prior to and during the evaluation for transplant.</li>
<li style="font-size:11px">Lack of reliable, consistent caregivers.  This means not having people available before and after transplant to provide care.  Caregivers will need to be available 24 hours a day to help with many tasks, including helping drive to and from appointments, helping with house care needs, assisting with medication and medical care, and being available to assist if the patient becomes ill.  Transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs.</li>
<li style="font-size:11px">Inability to relocate to the greater Seattle area for at least 3 months after the transplant for ongoing care, for those patients who reside > 2 hours away.</li>
<li style="font-size:11px">Inadequate insurance to cover the evaluation, pre-transplant care, transplant, and post-transplant care including medications.</li>

</ul>			
						
				<%	' *******************************************************************************************************
					'  if the organ is KP
					' *******************************************************************************************************	
				else
				
				
				if objRS("ReasonGraftLoss") then note = note &"<br>- Renal disease with a significant potential for recurrence and early kidney graft loss"
					       if objRS("ReasonLupus") then note = note &"<br>- Active inflammatory kidney disease"
					       if objRS("ReasonTreatInf") then note = note &"<br>- Acute or chronic medical condition such as active infection or open wound that requires ongoing treatment"
					       if objRS("ReasonWeight") then note = note &"<br>- BMI>38"
					       if objRS("ReasonAbdSurgery") then note = note &"<br>- Multiple prior abdominal surgeries"
					       if objRS("ReasonOncology") then note = note &"<br>- History of malignancy within the window for recurrence surveillance"
					       if objRS("ReasonCardiac") then note = note &"<br>- Significant cardiac disease"
					       if objRS("ReasonVascular") then note = note &"<br>- Significant vascular disease including peripheral or cerebrovascular"
					       if objRS("ReasonDecompensation") then note = note &"<br>- Medical conditions with substantial potential for decompensation and deterioration in quality of life after exposure to immunosuppression and kidney transplantation"
					       if objRS("ReasonMobility") then note = note &"<br>- Limited mobility or inability to move and or walk, this includes the inability to participate in physical therapy as directed"
					       if objRS("ReasonInadequateSupport") then note = note &"<br>- Limited care support. Patients will need to continue to identify appropriate caregivers. Kidney  transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs. This includes incarceration preventing immediate access to adequate transplant medical care"
					       if objRS("ReasonNotRelocating") then note = note &"<br>- Inability to relocate to the greater Seattle area for at least 6 weeks after the transplant for ongoing specialized care, for those patients who reside away from immediate access to specialized care"
					       if objRS("ReasonGraftFailureHx") then note = note &"<br>- Failure of prior kidney graft from non-compliance"
					       if objRS("ReasonLifeExpect") then note = note &"<br>- Life expectancy less than 5 years"
					       if objRS("ReasonInfection") then note = note &"<br>- Chronic active infection that cannot be treated eg: as bone infection or decubitus ulcers"
					       if objRS("ReasonCancer") then note = note &"<br>- Active malignancy /history of malignancy with a prohibitively high risk of cancer recurrence after transplant"
					       if objRS("ReasonPulmonary") then note = note &"<br>- Severe pulmonary disease"
					       if objRS("ReasonVesselDz") then note = note &"<br>- Severe blood vessel disease (peripheral, coronary, cerebral)"
					       if objRS("ReasonPsychia") then note = note &"<br>- Severe debility"
					       if objRS("ReasonAtheros") then note = note &"<br>- Severe aortoiliac atherosclerosis precluding successful transplant or to induce significant risk to the patient from surgery (limb loss or death)"
					       if objRS("ReasonNutrition") then note = note &"<br>- Severe malnutrition"
					       if objRS("ReasonGastroparesis") then note = note &"<br>- Severe untreatable diabetic gastroparesis and/or bowel dismotility"
					       if objRS("ReasonPGraftFailureHx") then note = note &"<br>- Failure of prior pancreas graft from non-compliance"
					       if objRS("ReasonThrombosis") then note = note &"<br>- Severe thrombophilia/hypercoagulability with significant risk of thrombosis (blood clot)"
					       if objRS("ReasonBMI30") then note = note &"<br>- BMI>30"
					       if objRS("ReasonObesity") then note = note &"<br>- Morbid obesity, defined as BMI>40"
					       if objRS("ReasonAdvLDz") then note = note &"<br>- Advanced liver disease where a patient is not eligible for simultaneous liver tx"
					       if objRS("ReasonShortGut") then note = note &"<br>- Short gut syndrome / severe malabsorption disorder"
					       if objRS("ReasonHIV") then note = note &"<br>- HIV + status with CD4 counts < 200/mm3 / detectable viral load"
					       if objRS("ReasonAnatomie") then note = note &"<br>- Anatomic issues technically precluding  the transplantation including multiple prior abdominal surgeries, radiation exposure, extensive scarring"
					       if objRS("ReasonDrug") then note = note &"<br>- Active substance (which could include prescription medications, illicit drugs, alcohol and Marijuana) use deemed to be harmful by team member specialists "
					       if objRS("ReasonTreatSubst") then note = note &"<br>- Refusal of evaluation, treatment and follow up for substance use history when required"
					       if objRS("ReasonSmoking") then note = note &"<br>- Tobacco use"
					       if objRS("ReasonNonCompl") then note = note &"<br>- History of noncompliance with high potential for noncompliance as assessed by the team member specialists"
					       if objRS("ReasonPsychSo") then note = note &"<br>- Poorly controlled mental illness or mental illness that is refractory to treatment/medication"
					       if objRS("ReasonRefuseBlood") then note = note &"<br>- A priori refusal of blood products by a patient with a significant likelyhood of requiring lifesaving blood products in the perioperative period"
					       if objRS("ReasonMedsCompl") then note = note &"<br>- Inability to personally understand and manage, or have a caregiver help to manage, the medical treatments that are needed for a successful transplant patient including inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed"
					       if objRS("ReasonFin") then note = note &"<br>- Inadequate insurance to cover the evaluation, pre-transplant care, transplant, and post-transplant care including medications"
					       
					       if Len(objRS("OtherContraindications"))>0 then note = note &"<br>- "&objRS("OtherContraindications") 
				
				%>
				<p>
					<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						
					
					<%If objRS("KPFollowupLetter") then%>
					
						<br><br>We are writing regarding your evaluation with our program for Kidney Transplant. Review of your chart reveals that the following items still need to be completed.
						<br><%=objRS("ItemsPending")%>
						<br>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						<br>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following is required prior to starting the rest of your work up testing:
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						<p>Your nurse coordinator will review the results and will contact you to ask you to move on to the next step of your work up testing.
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These tests will be needed next to help the team with your evaluation.
						<%if objRS("EmployLName")= "Burman" then %>
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						<%elseif objRS("EmployLName")= "Morantes" then %>
						<b> Your Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> will call to schedule these tests at the UWMC.</b>
						<%else %>
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						
						<%end if%> 
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						<p>
						
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<br>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These items can be completed on the day of your team/surgeon visit:
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    <p>
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following are miscellaneous items needed to complete your evaluation:
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    
						<p>
						
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
						
					<%ElseIf objRS("Decision")="Denied" and (objRS("DenyOption")="Can be re-referred if issues resolved"  or objRS("DenyOption")="Can send records to other tx program" or Len(objRS("DenyOption"))=0) then%>
						<br>
						<br>Thank you for your recent visit to the University of Washington Medical Center for Kidney transplant evaluation. Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria and your medical condition we do not feel transplant is a safe option for you at this time due to the presence of the following contraindications as outlined below:
						<%=note %>
						<br>Although your referral is now closed, you may be re-referred by your nephrologist once the following goals have been met.
						<br>
						<%=objRS("OtherReason")%>
						
						<br>
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
					
					<%ElseIf objRS("Decision")="Delisted" and (objRS("DenyOption")="Can be re-referred if issues resolved"  or objRS("DenyOption")="Can send records to other tx program" or Len(objRS("DenyOption"))=0) then%>
						<br>
						<br>Thank you for your interest in kidney transplantation with the University of Washington Medical Center. Your transplant candidacy was re-reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria and your medical condition we do not feel transplant is a safe option for you at this time. Due to the presence of the following contraindications as outlined below, you have been removed from the UNOS deceased donor waitlist at the University of Washington:
						<%=note %>
						<br>Although your referral is now closed, you may be re-referred by your nephrologist once the following issues have been addressed.
						<br>
						<%=objRS("OtherReason")%>
						
						<br>
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
						
					<%ElseIf objRS("Decision")="Denied" and objRS("DenyOption")="Cannot be re-referred"  then %>
						
						<br>Thank you for your interest in the University of Washington Medical Center for Kidney transplant. The Transplant Team has reviewed your medical records and determined that transplant is not a safe treatment choice for you due to the presence of the following contraindications as outlined below.
						<%=note %>
						<br>
						<br> <%=objRS("OtherReason")%>.
						<br>
						<br>We understand that this is a difficult time for you, but transplant is not the optimal treatment for all kidney failure patients and due to your risk for complications the team feels you will do better on dialysis.
						<br>
						<br>Thank you for being a part of our transplant program. We value your health and safety and wish you the best.
						<br>
						<br>Please feel free to call if you have any questions. You can reach your Transplant Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
					<%ElseIf objRS("Decision")="Delisted" and objRS("DenyOption")="Cannot be re-referred"  then %>
						
						<br>Thank you for your interest in kidney transplantation with the University of Washington Medical Center. Your transplant candidacy was re-reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria and your medical condition we do not feel transplant is a safe option for you at this time. Due to the presence of the following contraindications as outlined below, you have been removed from the UNOS deceased donor waitlist at the University of Washington:
						<%=note %>
						<br>
						<br> <%=objRS("OtherReason")%>.
						<br>
						<br>We understand that this is a difficult time for you, but transplant is not the optimal treatment for all kidney failure patients and due to your risk for complications the team feels you will do better on dialysis.
						<br>
						<br>Thank you for being a part of our transplant program. We value your health and safety and wish you the best.
						<br>
						<br>Please feel free to call if you have any questions. You can reach your Transplant Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
					
													
					<%Elseif objRS("Decision")="Approved Pending" or objRS("Decision")="Approved Pending-Surgeon Talk"  or objRS("Decision")="Approved Pending-Team Visit" or objRS("Decision")="Approved-COVID Wait Time" then%>
						
						<br><br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria, you are medically cleared for transplant. <b>You will be listed once the following is completed: </b> 
						<%if objRS("PendingConsents") and objRS("PendingFinClearance") and objRS("PendingSecondABO") and len(objRS("PendingOther"))>0 then%>
						signed consent forms, financial clearance, second blood type, and <%=objRS("PendingOther")%>.
						
						<%elseif objRS("PendingConsents") and objRS("PendingFinClearance") and objRS("PendingSecondABO") then %>
						signed consent forms, financial clearance, and second blood type.
						<%elseif objRS("PendingConsents") and objRS("PendingFinClearance") and len(objRS("PendingOther"))>0 then %>
						signed consent forms, financial clearance, and <%=objRS("PendingOther")%>.
						<%elseif objRS("PendingConsents") and objRS("PendingSecondABO") and len(objRS("PendingOther"))>0 then %>
						signed consent forms, second blood type, and <%=objRS("PendingOther")%>.
						<%elseif objRS("PendingFinClearance") and objRS("PendingSecondABO") and len(objRS("PendingOther"))>0 then%>
						financial clearance, second blood type, and <%=objRS("PendingOther")%>.
						
						<%elseif objRS("PendingConsents") and objRS("PendingSecondABO") then%>
						signed consent forms and second blood type.
						<%elseif objRS("PendingConsents") and objRS("PendingFinClearance") then %>
						signed consent forms and financial clearance.
						<%elseif objRS("PendingConsents") and len(objRS("PendingOther"))>0 then%>
						signed consent forms and <%=objRS("PendingOther")%>.
						<%elseif objRS("PendingSecondABO") and objRS("PendingFinClearance") then %>
						second blood type and financial clearance.
						<%elseif objRS("PendingSecondABO") and len(objRS("PendingOther"))>0 then%>
						second blood type  and <%=objRS("PendingOther")%>.
						<%elseif objRS("PendingFinClearance") and len(objRS("PendingOther"))>0 then %>
						financial clearance and <%=objRS("PendingOther")%>.
						
						<%elseif objRS("PendingConsents") then %>
						signed consent forms.
						<%elseif objRS("PendingSecondABO") then %>
						second blood type.
						<%elseif len(objRS("PendingOther"))>0 then %>
						<%=objRS("PendingOther")%>.
						<%elseif objRS("PendingFinClearance") then%>
						<br />financial clearance - This requires no action on your part. Our financial coordinator will be contacting your insurance for final listing authorization for transplant. 
						<%end if%>
						<br>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following is required prior to starting the rest of your work up testing:
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						<p><br>Your nurse coordinator will review the results and will contact you to ask you to move on to the next step of your work up testing.
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These tests will be needed next to help the team with your evaluation.
						<%if objRS("EmployLName")= "Burman" then %>
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						<%elseif objRS("EmployLName")= "Morantes" then %>
						<b> Your Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> will call to schedule these tests at the UWMC.</b>
						<%else %>
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						
						<%end if%> 
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						<p>
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<br>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These items can be completed on the day of your team/surgeon visit:
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    <p>
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following are miscellaneous items needed to complete your evaluation:
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    
						<p>
						
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
						
					<%Elseif objRS("Decision")="Deferred" or objRS("Decision")="Deferred-COVID Wait Time"  then%>
						<br>
						<br>Thank you for considering the University of Washington for your transplant evaluation. Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria we have determined that we need more information before we can be certain that transplant is a safe treatment choice for you.
						<b>Please be aware that you are not yet listed for transplantation at our center.</b>
						<br>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						
						<br>
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following is required prior to starting the rest of your work up testing:
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						<p>Your nurse coordinator will review the results and will contact you to ask you to move on to the next step of your work up testing.
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These tests will be needed next to help the team with your evaluation.
						
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						
					
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						<p>
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<br>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These items can be completed on the day of your team/surgeon visit:
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    <p>
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following are miscellaneous items needed to complete your evaluation:
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    
						<p>
						
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
					
					<%Elseif objRS("Decision")="Patient Withdraw" then%>
						
						<br><br>Your transplant candidacy was re-reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%>. Based on your decision not to pursue transplantation at our center, your transplant referral has been closed, however, we will welcome a re-referral from your primary care physician if you decide to proceed with this process in the future.
						<br>
						<br><b>Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						
					
					<%Elseif objRS("Decision")="Status Unchanged" then%>
						
						<br><br>Your transplant candidacy was re-reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria, your status on the UNOS waiting list remains the same. However, the following testing is required to maintain your status.
						<br>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following is required prior to starting the rest of your work up testing:
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						<p>Your nurse coordinator will review the results and will contact you to ask you to move on to the next step of your work up testing.
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These tests will be needed next to help the team with your evaluation.
						
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						<p>
						
						If the required testing has been completed, please have the physician fax records to 206-598-2201.
						<br>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<br>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These items can be completed on the day of your team/surgeon visit:
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    <p>
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following are miscellaneous items needed to complete your evaluation:
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    
						<p>
						
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
					
					<%Elseif objRS("Decision")="Status Unchanged-Hold" then%>
						
						<br><br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria, your status on the UNOS waiting list remains the same. 
						<b>Your current listing status is "Temporary Hold". Your name is still on the transplant wait list but you will not be called for organ offers.</b> You will continue to accrue wait time while you are on hold. You do not need to send in your monthly sampler while on hold.
						<br><br >
						In order to remain on the waitlist and continue candidacy for transplant the following tests will be needed to help the team with your evaluation.
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    <p>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						<br>
											
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
					
					<%Elseif objRS("Decision")="Status Unchanged-Active" then%>
						
						<br><br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria, your status on the UNOS waiting list remains the same. 
						<b>Your current listing status is active. This means that you are able to receive organ offers.</b>
						<br><br >
						However, the following testing is required to maintain your active status.
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    <p>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						<br>
						<br>As a reminder, please make sure that when you receive that mailer from the Histocompatibility Lab in Seattle that you have your blood drawn and the sample mailed back to them immediately. If you do not have a recent blood sample in the Histocompatibility Lab, you may be bypassed for a kidney offer.
						<br>					
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. <b>Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.</b>
					
					
					
					<%Elseif objRS("Decision")="Status Changed" then%>
						<br><br>You transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria; your status on the UNOS waiting list has been changed to <b>"Temporary Hold"</b>. Your name is still on the transplant waitlist but you will not be called for organ offers.
						You will continue to accrue wait time while you are on hold. You do not need to send in your monthly sampler while on hold.
						<br />
						<br />The reason for the change is:
						<br>
						<br>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>.</b>
						<p>
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. <b>Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627</b>.
					
					<%Elseif objRS("Decision")="Status Changed-Hold to Active" then%>
						<br><br>You transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria; your status has been changed to active on the waiting list.
						<br>
						<br>Below are your responsibilities while you are waiting:
						<br>
						<br><b>When to notify the transplant center:</b>
						<ul>
						<li>If you change your address or telephone number - <b>When a donor becomes available, it is imperative to be able to reach you at any given moment. Please make sure that you always answer your phone, especially in the middle of the night.</b></li>
						<li>If you are hospitalized or have a serious infection.</li>
						<li>If you begin dialysis or change dialysis center or schedule.</li>
						<%If objRS("Gender")="F" then Response.write "<li>If you become pregnant.</li>"%>
						<li>If you receive a blood transfusion.</li>
						<li>If there is a change in your insurance coverage.</li>
						<li>If you need to travel, contact me in advance so that we have additional contact numbers or we know not to call you during that time.</li>
						</ul>
						<p>
						<b>What to expect while you are waiting:</b>
						<ul>
						<li>You will receive a periodic mailing tube from the Histocompatibility Laboratory in Seattle. This is for you to send in a blood serum sample to
						keep your status active on the list. Your dialysis nurse or lab tech can fill this for you. Please make sure that the sample is labeled with your name, the date drawn and sent back to the lab immediately.</li>
						<li>It is unknown how long the wait for an organ can be. This waiting period is generally regarded as the most stressful time during the transplant process. Maintaining your physical and emotional health is extremely important to us and we encourage you to live and travel
						normally during this time. Please refer to your transplant guidebook for tips to help you during the wait.</li>
						<li>You will require yearly updates. We will notify you by letter during that time.</li>
						</ul>
						<p>
						<b>Things to do:</b>
						<ul>
						<li>You need to get your annual flu vaccine every fall before and after transplant.</li>
						<li>Prioritize completion of the Hepatitis B virus vaccination series.</li>
						<li>Maintain your oral health with yearly and as needed dental visits.</li>
						<li>Maintain your activity and exercise to promote fitness.</li>
						<li>Also, please remember that tobacco and marijuana of any form, are health risks and are absolutely prohibited.</li>
						</ul>
						<p>
						<b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>.</b>
					    <br>
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. <b>Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627</b>.
					<%Elseif objRS("Decision")="Status Changed-Active to Hold" then%>
						<br><br>You transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria; your status on the UNOS waiting list has been changed to <b>"Temporary Hold"</b>. Your name is still on the transplant waitlist but you will not be called for organ offers.
						You will continue to accrue wait time while you are on hold. You do not need to send in your monthly sampler while on hold.
						<br />
						<br />The reason for the change is:
						<br>
						<br>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>.</b>
						<p>
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. <b>Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627</b>.
					
					<%ElseIf objRS("Decision")="Termination of Referral" then %>
						
						<br><br>Thank you for your interest in the University of Washington Medical Center for Kidney transplant. You transplant referral was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria and your medical condition, we do not feel that transplant is a safe treatment option for you due to the presence of the following contraindications as outlined below.
						<%=note %>
						<%If len(objRS("OtherReason"))>0 then response.write "<br><br>"&objRS("OtherReason")%>.
						<br>
						 <%If objRS("DenyOption")="Cannot be re-referred" then%>
						 <br>We understand that this is a difficult time for you, but transplant is not the optimal treatment for all patients with kidney failure. Due to your high risk for complications, the physicians feel you will do better on dialysis. Our transplant team supports the best treatment plan for you as an individual. Even though our program does not feel that transplant is a safe treatment for you, it is possible that another program may feel differently. You have the option of obtaining a second opinion at another transplant program.
						 <br>
						<br>Thank you for being a part of our transplant program. We value your health and safety and wish you the best.
						<%else %>
						<br>Although your referral is now closed, you may be re-referred by your nephrologist once the following goals have been met.
						<br>
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
						<%end if %>	
						
					<%Elseif objRS("Decision")="Approved" then%>
						
						<br><br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria, you are medically cleared for transplant. <b>You will be listed once the following is completed. </b>
						<br>
						<br><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN with any questions or concerns at <%=objRS("Phone")%>. </b>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following is required prior to starting the rest of your work up testing:
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						<p>Your nurse coordinator will review the results and will contact you to ask you to move on to the next step of your work up testing.
						<br>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These tests will be needed next to help the team with your evaluation.
						<%if objRS("EmployLName")= "Burman" then %>
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						<%elseif objRS("EmployLName")= "Morantes" then %>
						<b> Your Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> will call to schedule these tests at the UWMC.</b>
						<%else %>
						<b> Please contact the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to schedule these tests at the UWMC.</b>
						
						<%end if%>
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						<p>
						<br>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<br>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>These items can be completed on the day of your team/surgeon visit:
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    <p>
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<br><br>The following are miscellaneous items needed to complete your evaluation:
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    
						<p>
						
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
						
					<%End If%>
						<br>
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b>Transplant Team 
						<br>UWMC Kidney/Pancreas Transplant Services</b>
						
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	
							
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						    objRS1.Open "Select * from qDialysis where (ReferralID =" & Request.QueryString("Referral")&") ", Oconn, 1, 3
							If not objRS1.EOF then%>		
							<br><br><%=objRS1("Center")%>
							<br><%=objRS1("Address")%>
							<br><%If Len(objRS1("State"))>0 then response.Write objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
							<%if InStr(objRS1("ShortName"),"NKC") then %>
							    <i><br>Mailing Address: NWKC SeaTac Pavilion Attn: HIM
							    <br>17900 International Blvd. S.
							    <br>SeaTac, WA 98188
							    <br>Fax: 206-901-8722</i>
						    <%end if %>
							<%End If
							
							objRS1.Close
							Set objRS1 = Nothing%>
							<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. Listing at other centers in the Seattle or Spokane area will not change your waiting time as all 
						of these programs have patients on the same list. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						You may check the UNOS website at <u>http://unos.org</u> to determine the waiting times for different regions of the country.
						If you would like additional information on these options, please contact your transplant coordinator at 206-598-6994.
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
						</font>
						<br>
						<br>
						<hr>
											
<br><p style="page-break-before: always">

<font size=+3><b>OPTN </font>
<br><font size=+2><center>The Organ Procurement and Transplantation Network
<br>Toll-free patient services line:
<br>Your resource for organ transplant information</center></b></font>

<br>If you have a question regarding your own medical care, you always should call your transplant hospital first. However, for general organ transplant-related information, you can call the Organ Procurement and Transplantation Network (OPTN) toll-free patient services line at <b>1-888-894-6361</b>. Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family members, can call this number to:
<br>
<br><li>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.
<br><li>Get a free patient information kit with helpful booklets, waiting list and transplant information, and a list of all transplant hospitals.
<br><li>Ask questions about the OPTN website (<u>https://optn.transplant.hrsa.gov/</u>), the United Network for Organ Sharings (UNOS) website (<u>https://unos.org/</u>), or the UNOS website for living donors and transplant recipients. (<u>https://www.transplantliving.org/</u>).
<br><li>Learn how the OPTN can help you.
<br><li>Talk about any concerns that you may have with a transplant hospital.
<br />
<br>The nation's transplant system, the OPTN, is managed under federal contract by the United Network for Organ Sharing (UNOS), which is a non-profit charitable organization. The OPTN helps create and define organ sharing policies that make the best use of donated organs. This process continuously evaluating new advances and discoveries so policies can be adapted to best serve patients waiting for transplants. To do so, the OPTN works closely with transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public. All transplant programs and organ procurement organizations throughout the country are OPTN members and are obligated to follow the policies the OPTN creates for allocating organs.
<br />
<br>The OPTN also is responsible for:
<br />
<br><li>Providing educational material for patients, the public, and professionals.
<br><li>Raising awareness of the need for donated organs and tissue.
<br><li>Coordinating organ procurement, matching, and placement.
<br><li>Collecting information about every organ transplant and donation that occurs in theUnited States.
<br />
<br><i><b>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical care including medical records, work-up progress, and test results.</b></i>
<br />
<br>We are not your transplant hospital, and our staff will not be able to answer questions about your case, so please keep your transplant hospital's phone number handy.
<br />
<br>However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our toll-free patient services line at <b>1-888- 894-6361</b>.



<%If objRS("Decision")<>"Denied" then%>	
						<br>
						<br><p style="page-break-before: always">
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<p>
						To Patient: Please give form to your dental provider.
						<br>
						<br>
						To Whom It May Concern:
						<br>
						<br>
						Your patient is undergoing an evaluation for transplantation. As a routine part of the evaluation, patients are required to have a current assessment of their dental health. Patients need to be cleared for any dental abscess or infection. Please complete the following when the assessment is complete and send to:
						<br>
						
						<center>
						<p>UWMC Kidney/Pancreas Transplant Services
						<br>Attn: <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN
						<br>1959 NE Pacific Street, Box 356174
						<br>Seattle, WA 98195-6174
						<br>
						<br><b><u>FAX to (206)598-2201</u></b>
						<br>
						<br><b><font size="+1">Dental Clearance for Pre-Kidney Transplant Evaluation</font></b>
						</center>
						<br>
						<table border=0 cellpadding="0" cellspacing="0"  width="100%">
						<tr>
						    <td width="50%" >Patient Name: <u><%=objRS("FirstName")&" "& objRS("LastName")%></u></td>
						    <td height ="50" width="50%">DOB: <u><%=objRS("DOB")%></u></td>
						</tr>
						<tr>
						    <td height ="50">1. Dental Condition:</td>
						    <td>GOOD &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; FAIR &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; POOR</td>
						</tr>
						<tr>
						    <td height ="50">2. Are teeth and gums free of infection?</td>
						    <td>YES &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; NO</td>
						</tr>
						<tr>
						    <td height ="50">3. If no, what is the treatment plan?</td>
						    <td></td>
						</tr>
						<tr>
						    <td colspan="2" height ="20">___________________________________________________________________________</td>
						   
						</tr>
						<tr>
						    <td height ="50">4. Date of Exam: ___________________ </td>
						    <td></td>
						</tr>
						<tr>
						    <td colspan="2" height ="30">Dentist Name (printed): ____________________________________ </td>
						   
						</tr>
						<tr>
						    <td colspan="2" height ="30">Dentist Signature: ____________________________________ </td>
						   
						</tr>
						<tr>
						    <td colspan="2" height ="30">Office Phone Number: ____________________________________ </td>
						   
						</tr>
						</table>
						<br>** After transplant, patients should receive antibiotic prophylaxis as recommended by the American Heart Association.
						<br>
						<br>
						<center><font size="-1"><b>Transplant Services</b><br>1959 NE Pacific Street, Seattle, WA 98195 &nbsp;&nbsp;&nbsp; <%=objRS("Phone")%></font></center>
						
						<%end if %>
						
				<%end If%>	
					
			       

							
					
				<%	End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
