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

					If not objRS.EOF then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
				<%  ' *******************************************************************************************************
					'  if the patient is a living donor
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
						<br>Your Living Donor Candidacy was reviewed at our Selection Conference on <%=objRS("Committee")%> and based on our selection criteria, you are cleared to proceed with the donation process. The following testing is required to complete your work up. This testing should not be charged to you or your insurance. If you do receive a bill for these tests, please contact the Living Donor Program.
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
						<br>Upon review by the transplant team on <%=objRS("Committee")%>, it was determined that you are approved as living kidney donor. 
						<%If len(objRS("TentativeSurgery"))>0 then %>
						Your surgery date is tentatively set for <%=objRS("TentativeSurgery") %>. You will be contacted by the Surgery Schedulor to discuss your schedule for donation. 
						<%else %>
						Next step in the process is determining an operation date. You will be contacted by the Surgery Schedulor to discuss your plan for donation. 
						<%end if %>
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
						Other recommendations may be made at that point. If you have any questions please feel free to contact the transplant program at 206-598-8882. 

						<%ElseIf objRS("Decision")="Denied" then %>
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=6 cols=100 name="txtDenial" >Your case was presented to the Liver Transplant Committee on <%=objRS("Committee")%>. Based on our selection criteria it was determined that <b>you are not a transplant candidate at our facility.</b> The following issues were identified: <%=objRS("OtherReason")%></textarea>	
							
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
						<br>Please know that there are other transplant centers in the United States available to you. Please contact us if you would like your medical records sent to other transplant centers. 
						<br><br>We recommend that you continue to see your primary care provider with regular follow-ups every 6 months including abdominal CT scans to screen for hepatocellular carcinoma. Please do not hesitate to contact us at 206-598-8882 with any questions or concerns.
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
						We recommend that you continue to follow-up with your primary care provider with routine office visitis and imaging of your liver every 6 months. When your primary care physician determines you could benefit from liver transplantation, please have him refer you to a local program. You can call our office at any time to have your records sent to another program of your choice.
						 <br />
						 <br />If you have any questions please feel free to contact your coordinator at 206-598-4780.
						<%end If%>
						
						<%Elseif objRS("Decision")="Approved" or objRS("Decision")="Approved Pending" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form5">
							<input type="hidden" name="Action" value="Update" ID="Hidden4">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea4">The Liver Transplant Selection Committee has reviewed your case on <%=objRS("Committee")%>. Based on our selection criteria a decision was made to <b>accept you for liver transplant candidacy.</b> Before we can place your name on the active waiting list, the following items will need to be completed<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days"%>: <%=objRS("ItemsPending")%></textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit7"></form>	
						<%end if %>
						<%if objRS("PatientType")<>"Donor" then%>
						Once these items have been completed, we can proceed towards putting you on the list for transplant. 
						<%end If%>
						<%end If%>
						If you have any questions please feel free to contact your coordinator at 206-598-4780. 
						
						
						<%Elseif objRS("Decision")="Approved Med WU" then%>
					
						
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
						If you have any questions please feel free to contact your nurse coordinator at 206-598-4780. 
						
						<%Elseif objRS("Decision")="Discussed" then%>
					
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form17">
							<input type="hidden" name="Action" value="Update" ID="Hidden15">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea13">The Liver Transplant Selection Committee has preliminarily reviewed your case on <%=objRS("Committee")%>. The committee has decided that in addition to the testing you are currently going through, the following items will need to be completed<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days"%>:</textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit3"></form>	
						<%end if %>
						<%end If%>
						If you have any questions please feel free to contact your nurse coordinator at 206-598-4780. 


						<%Elseif objRS("Decision")="Approved Pending-Pre"  then%>
						
						
						<%If Request.Form("Action") = "Update" Then%>
						Your medical case was presented to the Liver Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic liver transplantation pending appropriate timing for transplant.</b>
						Until your liver disease progresses and are closer to liver transplantation, we will continue to follow your liver disease in our Pre-Liver Transplant Clinic. Your MELD score today is <%=Request.Form("txtMELD")%>.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your liver disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <%=Request.Form("txtMonth")%>. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Liver Transplant Team at 206-598-8882.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, at <%=objRS("Phone")%> with any questions or concerns.

						
							
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form6">
							<input type="hidden" name="Action" value="Update" ID="Hidden5">
							Your medical case was presented to the Liver Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic liver transplantation pending appropriate timing for transplant.</b>Until your liver disease progresses and are closer to liver transplantation, we will continue to follow your liver disease in our Pre-Liver Transplant Clinic. Your MELD score today is <input type=text name=txtMELD  size=3 ID="Text1">.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your liver disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <input type=text name=txtMonth  size=3 >. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Liver Transplant Team at 206-598-8882.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, at <%=objRS("Phone")%> with any questions or concerns.

							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit5"></form>
						<%end If%>
						
						<%Elseif objRS("Decision")="Approved Pending-Timing"  then%>
						Your medical case was presented to the Liver Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic liver transplantation pending appropriate timing for transplantation.</b>
						Until your liver disease progresses and are closer to liver transplantation, we will follow your liver disease in our Transplant Clinics.
						<br>
						<br>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form7">
							<input type="hidden" name="Action" value="Update" ID="Hidden6">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea6">As we follow you in our Transplant Clinics, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer). Please be assured that if, and when, your liver disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing will be reviewed prior to listing. Before we can place your name on the active waiting list, the following items will need to be completed<%if Len(objRS("DeferredDays"))>0 then response.Write " within "&objRS("DeferredDays")&" days"%>: <%=objRS("ItemsPending")%></textarea>	
							
						<%end If%>
						<%if not objRS1.EOF then%>
						<!-- #include file="pendingItemsDisplayLiver.inc" -->
						
						<p>
						<%If Request.Form("Action") = "Update" Then%>
						<%else %>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>	
						<%end if %>
						<%end if %>
						We will be contacting you to schedule that appointment in the near future. If you have any immediate concerns or questions regarding this, please feel free to contact the Liver Transplant Team at 206-598-8882.
						
						
						
						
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
						<br><br>If you have questions or need assistance with obtaining resources, please contact your Nurse Coordinator or Social Worker at 206-598-4780. 
                        <%Else %>
						  Once you have attended to the above-noted issues, your case may be reviewed with the transplant committee. If you comply with the stated issues, you may continue with the work-up process. If you return for
						medical work-up for living donor candidacy, you will be scheduled with your designated Social Worker for follow-up.
						<br><br>If you have questions or need assistance with obtaining resources, please contact your Nurse Coordinator or Social Worker at 206-598-4780. 
                         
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
						<br>Once these items have been completed, your case will be reviewed by the Liver Transplant Selection Committee. If you have any questions please feel free to contact your transplant coordinator at 206-598-4780. 
											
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
						<b>Liver Transplant Selection Committee
						<br>University of Washington Medical Center
						<br>Liver Transplant Program</b>
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 206-598-8882.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.</font>
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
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
						Other recommendations may be made at that point. If you have any questions please feel free to contact the transplant program at 206-598-8882. 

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
						<br>Please know that there are other transplant centers in the United States available to you. Please contact us if you would like your medical records sent to other transplant centers. 
						<br><br>We recommend that you continue to see your primary care provider with regular follow-ups every 6 months including abdominal CT scans to screen for hepatocellular carcinoma. Please do not hesitate to contact us at 206-598-8882 with any questions or concerns.
						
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
						Once these items have been completed, we can proceed towards putting you on the list for transplant. 
						<%end If%>
						If you have any questions please feel free to contact your nurse coordinator at 206-598-8882. 
						
						
						<%Elseif objRS("Decision")="Approved Med WU" then%>
					
						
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
						If you have any questions please feel free to contact your coordinator at 206-598-8882. 
						
						


						<%Elseif objRS("Decision")="Approved Pending-Pre"  then%>
						
						
						<%If Request.Form("Action") = "Update" Then%>
						Your medical case was presented to the Intestine Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic Intestine transplantation pending appropriate timing for transplant.</b>
						Until your Intestine disease progresses and are closer to Intestine transplantation, we will continue to follow your Intestine disease in our Pre-Intestine Transplant Clinic. Your MELD score today is <%=Request.Form("txtMELD")%>.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your Intestine disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <%=Request.Form("txtMonth")%>. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Intestine Transplant Team at 206-598-8882.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, at <%=objRS("Phone")%> with any questions or concerns.

						
							
						<%else%>
							<form action="LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form13">
							<input type="hidden" name="Action" value="Update" ID="Hidden11">
							Your medical case was presented to the Intestine Transplant Selection Committee on <%=objRS("Committee")%> and you have been <b>approved for orthotopic Intestine transplantation pending appropriate timing for transplant.</b>Until your Intestine disease progresses and are closer to Intestine transplantation, we will continue to follow your Intestine disease in our Pre-Intestine Transplant Clinic. Your MELD score today is <input type=text name=txtMELD  size=3 ID="Text2">.
						<br>
						<br>As we follow you in our Transplant Clinic, you will continue to be seen every 6 months for clinic visits with lab work. You will also have periodic imaging to screen for hepatocellular carcinoma (liver cancer).  Any additional testing will be discussed with you. Please be assured that if, and when, your Intestine disease progresses your case will be re-evaluated for activation on the transplant list. At that time, any additional testing would be scheduled prior to listing.
						<br>
						<br>You will be due for a follow-up clinic visit during the month of <input type=text name=txtMonth  size=3 >. We will be contacting you to schedule that appointment in the near future.  If you have any immediate concerns or questions regarding this, please feel free to contact the Intestine Transplant Team at 206-598-8882.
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
						
						We will be contacting you to schedule that appointment in the near future. If you have any immediate concerns or questions regarding this, please feel free to contact the Intestine Transplant Team at 206-598-8882.
						
						
						
						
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
						<br><br>If you have questions or need assistance with obtaining resources, please contact your Nurse Coordinator or Social Worker at 206-598-8882. 

								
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
						Once these items have been completed, your case will be reviewed by the Intestine Transplant Selection Committee. If you have any questions please feel free to contact your transplant coordinator at 206-598-8882. 
												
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
						If you would like additional information on these options, please contact a Intestine transplant coordinator at 206-598-8882.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the transplant programs, including
transplant surgeon and transplant physician support and availability for
365 a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.</font>
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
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
						
				<%	' *******************************************************************************************************
					'  if the organ is KP
					' *******************************************************************************************************	
				else%>
					<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						
					<p>
					<%	If objRS("KPFollowupLetter") then%>
					
						<br>Your transplant workup was recently reviewed and the following testing is needed:
						<dl><dd>
						<!-- #include file="pendingItemsDisplay.inc" -->
						
						</dd></dl>
						<p><%=objRS("ItemsPending")%>
						<br>
						<%if objRS("EmployLName")= "Havens" then %>
						<br>Please contact your Program Coordinator, Christina Hart at 206-598-5180 if you would like to schedule the above tests at the UWMC.
						<%else %>
						<br>Please contact your Patient Services Specialist, Jessica Birklid at 206-598-4819 if you would like to schedule the above tests at the UWMC.
						<br>You will be contacted by your Patient Services Specialist, Jessica Birklid (206-598-4819) to schedule the above noted tests.
						<br />As you are a Group Health patient, your transplant workup will be scheduled at Group Health. If you have general testing questions you should contact your Patient Services Specialist, Jessica Birklid at 206-598-4819.
						<%end if%>
						<br />
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>. If the required testing has been completed, please have the physician fax records to 206-598-2201.
						<br>
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
						
						<%ElseIf objRS("Decision")="Denied" and (objRS("DenyOption")="Can be re-referred if issues resolved"  or objRS("DenyOption")="Can send records to other tx program" or Len(objRS("DenyOption"))=0) then%>
						<br>
						<br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria and your medical condition we do not feel transplant is a safe option for you at this time. We will need you to be re-referred by your nephrologist once the following issues have been addressed.
						<br>
						<%=objRS("OtherReason")%>
						
						<br>
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
						
						<%ElseIf objRS("Decision")="Denied" and objRS("DenyOption")="Cannot be re-referred"  then %>
						
						<br>The Transplant Team has reviewed your medical records and determined that you are not a candidate for <%= objRS("Organ")%> Transplant. Your risk of transplant surgery and immunosuppression (transplant medications) outweigh the benefit to you because of your many medical conditions.
						These conditions include: <%=objRS("OtherReason")%>.
						<br>
						<br>We understand that this is a difficult time for you, but transplant is not the optimal treatment for all kidney failure patients and due to your risk for complications the team feels you will do better on dialysis.
						<br />
						<br />Thank you for being a part of our transplant program. We value your health and safety and wish you the best.
						<br />
						<br />Please feel free to call if you have any questions. You can reach your Transplant Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
												
						<%Elseif objRS("Decision")="Approved Pending" or objRS("Decision")="Approved Pending-Surgeon Talk"  or objRS("Decision")="Approved Pending-Team Visit" then%>
						
						<br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria, you are medically cleared for transplant. However, you are not yet on the transplant list. You will be listed when we have obtained your 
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
						financial clearance.
						<%end if%>
						The following testing is required to complete your work up:
						
						<dl><dd>
						<!-- #include file="pendingItemsDisplay.inc" -->
						
						</dd></dl>
						<p><%=objRS("ItemsPending")%>
						<br>
						<%if objRS("EmployLName")= "Havens" then %>
						<br>Please contact your Program Coordinator, Christina Hart at 206-598-5180 if you would like to schedule the above tests at the UWMC.
						<%else %>
						<br>Please contact your Patient Services Specialist, Jessica Birklid at 206-598-4819 if you would like to schedule the above tests at the UWMC.
						<br>You will be contacted by your Patient Services Specialist, Jessica Birklid (206-598-4819) to schedule the above noted tests.
						<br />As you are a Group Health patient, your transplant workup will be scheduled at Group Health. If you have general testing questions you should contact your Patient Services Specialist, Jessica Birklid at 206-598-4819.
						<%end if%>
						<br />
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>. If the required testing has been completed, please have the physician fax records to 206-598-2201.
						<br>
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
						
						<%Elseif objRS("Decision")="Deferred" then%>
						
						<br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria we have determined that we need more information before we can make a decision. Your transplant clearance is deferred pending completion of the following:
						<dl><dd>
						<!-- #include file="pendingItemsDisplay.inc" -->
						
						</dd></dl>
						<p><%=objRS("OtherReason")%>
						<br>
						<%if objRS("EmployLName")= "Havens" then %>
						<br>Please contact your Program Coordinator, Christina Hart at 206-598-5180 if you would like to schedule the above tests at the UWMC.
						<%else %>
						<br>Please contact your Patient Services Specialist, Jessica Birklid at 206-598-4819 if you would like to schedule the above tests at the UWMC.
						<br>You will be contacted by your Patient Services Specialist, Jessica Birklid (206-598-4819) to schedule the above noted tests.
						<br />As you are a Group Health patient, your transplant workup will be scheduled at Group Health. If you have general testing questions you should contact your Patient Services Specialist, Jessica Birklid at 206-598-4819.
						<%end if%>
						<br />
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>. If the required testing has been completed, please have the physician fax records to 206-598-2201.
						<br>
						<br>We would like to again emphasize that while organs are available from deceased donors (cadaver) that given the prolonged waiting times, your outcome would be significantly better from a living donor. Take this time to consider your possible living donor options. If you have any questions or would like us to forward information about our living donor program, please contact us at 206-598-3627.
						
						
						<%Elseif objRS("Decision")="Approved" then%>
						
						<br>Your transplant candidacy was reviewed at our selection conference on <%=Monthname(Month(objRS("Committee")))&" "&Day(objRS("Committee"))&", "&Year(objRS("Committee"))%> and based on our selection criteria, you are medically cleared for transplant. However, the following testing is required to complete your work up:
						
						<dl><dd>
						<!-- #include file="pendingItemsDisplay.inc" -->
												
						</dd></dl>
						<p><%=objRS("ItemsPending")%>
						<br>
						<%if objRS("EmployLName")= "Havens" then %>
						<br>Please contact your Program Coordinator, Christina Hart at 206-598-5180 if you would like to schedule the above tests at the UWMC.
						<%else %>
						<br>Please contact your Patient Services Specialist, Jessica Birklid at 206-598-4819 if you would like to schedule the above tests at the UWMC.
						<br>You will be contacted by your Patient Services Specialist, Jessica Birklid (206-598-4819) to schedule the above noted tests.
						<br />As you are a Group Health patient, your transplant workup will be scheduled at Group Health. If you have general testing questions you should contact your Patient Services Specialist, Jessica Birklid at 206-598-4819.
						<%end if%>
						<br />
						<br>If you have any questions about the above requirements, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>. If the required testing has been completed, please have the physician fax records to 206-598-2201.
						<br>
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
						<br>
						<br>
						<br>
						<b>Transplant Team 
						<br>UWMC Kidney/Pancreas Transplant Services</b>
						
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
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
							<%End If
							
							objRS1.Close
							Set objRS1 = Nothing%>
							<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. Listing at other centers in the Seattle or Spokane area will not change your waiting time as all 
						of these programs have patients on the same list. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						You may check the UNOS website at <u>www.unos.org</u> to determine the waiting times for different regions of the country.
						If you would like additional information on these options, please contact your transplant coordinator at 206-598-6994.
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the transplant programs, including
transplant surgeon and transplant physician support and availability for
365 a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
						</font>
				<%end If%>	
					<br><p style="page-break-before: always">
			
					
<p><font size=+3>UNOS </font><font size=-2><i> Since 1984 -- sharing organs, sharing data, sharing life.</i> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font size=-4><b>www.unos.org</b>
<br />UNITED NETWORK FOR ORGAN SHARING</font>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;700 North 4th Street, Richmond, VA 23218
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;P.O. Box 2484, Richmond, VA 23218
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;tel:804-782-4800
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;fax:804-782-4817
							</font>


<br><br />
<font size=+1>The UNOS Toll-free Patient Services Line:<br /> Your Resource for Organ Transplant Information</font>


<br />
<br />If you have a question regarding your own medical care, you always should call your transplant hospital first. However, for general organ transplant-related information, you should call the United Network for Organ Sharing (UNOS) toll-free 
patient services line at <b>1-888-894-6361</b>. <br />Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family 
members, can call this number to:

<ul>
 <li>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.</li>
 <li>Get a free patient information kit with helpful booklets, waiting list and transplant information, and a list of all transplant hospitals.</li>
 <li>Ask questions about the Organ Procurement and Transplantation Network (OPTN) web site (<u>www.optn.transplant.hrsa.org/</u>); the UNOS Web site (<u>www.unos.org/</u>); 
     or the UNOS web site for living donors and transplant recipients (<u>www.transplantliving.org/</u>).</li>
 <li>Learn how UNOS and the OPTN can help you.</li>
 <li>Talk about any concerns that you may have with a transplant hospital.</li>
</ul>
UNOS is a not-for-profit organization that provides the administrative services for the national OPTN under federal contract to the Health Resources and Services Administration (HRSA), an agency under the U.S. Department of Health and Human Services (HHS).
<br />
<br />UNOS and the OPTN are responsible for:

<ul>
 <li>Providing educational material for patients, the public, and professionals.</li>
 <li>Raising awareness of the need for donated organs and tissue.</li>
  <li>Writing organ transplant policy with help from transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public.</li>
        
 <li>Coordinating organ procurement, matching and placement.</li>
 <li>Collecting information about every organ transplant and donation that occurs in the United States.</li>
 
</ul>

<b>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical
care including medical records, work-up progress, and test results.</b>
<br /><br /> UNOS is <i>not</i> your transplant hospital, and staff at UNOS <u>will not</u> be able to transfer you to your transplant hospital, so
keep your transplant hospital's phone number handy. 
<br /><br />However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our 
toll-free patient services line at <b>1-888-894-6361</b>.

<br />
<br />
<font size=-2>UNOS PIL Final Rev 1-21-2014
							
					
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
