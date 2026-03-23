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
					Dim objRS3
					Dim objCmd3
					Dim objCmd2
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					dim objCmd1
					Dim objParm
					Dim objParm2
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
					objCmd3.CommandText = "qWaitlist"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")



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
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				<%  ' *******************************************************************************************************
					'  if the patient is a living donor
					' *******************************************************************************************************	
				if objRS("PatientType")="Donor" then
				
					
									
				 ' *******************************************************************************************************
					'  if the organ is Liver
					' *******************************************************************************************************	
				elseif objRS("Organ")="Liver" then	%>
								
					<p>
					<%						
						If 	Request.QueryString("Type")="Recert"  then
						
						If Len(objRS("RecertDate"))>0 then%>
						<br>
						
						It is a requirement for UNOS that you update your MELD score within the UNOS UNET system to remain active on the transplant list. The MELD score is based on current laboratory testing.
						<br>
						<br>Your MELD score will need to be re-certified by <b><%=objRS("RecertDate")%></b>. Please take the enclosed lab slip either to your local physician's office <b>OR</b> here to the UWMC outpatient laboratory and have laboratory testing done anytime 
						between <%=objRS("TestStartDate")%> and <%=objRS("TestEndDate")%>. This is to accommodate for the turn around time for the results and the time it takes to have the results faxed to our office. 
						<br>
						<br><b>Please contact the transplant program coordinator at 206-598-5811 to confirm that you have received this notice AND to let her know what day you will be going in for labs and the location of the lab draw.</b> If your labs are not received within 48 hours of the day they are drawn, we may not be able
						to use them to re-certify you. This is why it is important to call us to let us know what day you will be going in for labs and the location of the lab draw. <b>If you have an upcoming appointment here at the UWMC prior to your MELD recertification due date, please call 206-598-5811. We may be able to use labs from your clinic date to update your MELD score.</b> 
						<br>
						<br>Please have lab results faxed to 206-598-5334. If the lab results are not entered into UNOS by the due date, <u><i>your score will automatically decrease and your status will be lowered.</i></u>
						<br>
						<br>For any medical questions please contact your transplant coordinator, <%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%> at <%=objRS("Phone")%>. 
						<br>
						<br><b>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.</b>
							<%Else%>
							PLEASE ENTER A RECERTIFICATION DATE ON THE LAST LINE IN THE UNOS ACTIVATION ACTIVITIES TABLE
							<%END IF%>
						<%ElseIf Request.QueryString("Type")="List" then %>
						
						<br><b>This is to confirm that as of <%=objRS("StartDate")%>, your name has been placed on the waiting list for a liver transplant at the University of Washington Medical Center. Your MELD score with UNOS is <%=objRS("MELDScore")%>.</b>
						The protocol states that you will need to be re-certified every <%if objRS("MELDScore")>=25 then response.write "7"%><%if objRS("MELDScore")<=24 and objRS("MELDScore")>=19 then response.write "30"%><%if objRS("MELDScore")<=18 then response.write "90"%> days.
						You will receive notification along with a lab slip by mail when your due date is approaching.
						<br>
						<br><b>When a donor liver becomes available, it is imperative to be able to reach you at any given moment.</b> We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you  have a cell phone, always keep it with you and
						make sure it is charged at all times. Also, if you ever need to travel, contact your transplant coordinator in advance so that we know not to call you during that time.
						<br>
						<br>Please remember that this waiting period is generally
regarded as the most stressful time during the whole transplant process.
Maintaining your physical and emotional health is extremely important to us.
Communicate any changes in your medical condition to us as soon as possible. If
you are evaluated in an emergency room or hospitalized for any reason, please
remind your doctor to send records of your evaluation to the transplant center,
as it may affect your status on the list. 
						<br><br>
If you need assistance, your transplant Social Worker
remains available via telephone. You will also be scheduled for
annual Social Work follow-ups should you remain listed for an extended
period. At any point you are welcome to attend the <i>Liver
Transplant Support Group. </i>It meets bimonthly at the Medical Center and is open to pre-transplant
candidates, post liver transplant patients, their families, and/or
designated support persons. Please contact your designated Social
Worker for the group schedules or more information.
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact the transplant coordinator at 206-598-0554.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
                        <br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
                        
						<br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-0554. 
						
						<%ElseIf Request.QueryString("Type")="ListABOi" then %>
						
						<br><b>This is to confirm that as of <%=objRS("StartDate")%>, your name has been placed on the waiting list for a liver transplant at the University of Washington Medical Center (UWMC). Due to your medical urgency, we listed you for an ABO incompatible liver transplant as well as a standard ABO compatible liver transplant. This means
						that you may be offered a liver from a blood group other than your own blood group. Receiving an incompatible liver transplant would necessitate additional medical therapies to reduce the risk of rejection, but may be the safest option overall for you given the progression of your liver disease. Your transplant surgeon, in consultation 
						with other physicians, will advise you and your family whether an ABO incompatible liver should be used if one becomes available before a standard ABO compatible liver. Your MELD score with United Network for Organ Sharing (UNOS) is <%=objRS("MELDScore")%>.</b>
						<br>
						<br>In the event that your condition improves, your MELD score will need to be recertified avery 90 days. You will receive notification along with a lab slip by mail when your due date is approaching.
						
						<br>
						<br><b>When a donor liver becomes available, it is imperative to be able to reach you at any given moment.</b> If you are discharged from the hospital, we will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you  have a cell phone, always keep it with you and
						make sure it is charged at all times. Also, if you ever need to travel, contact your transplant coordinator in advance so that we know not to call you during that time.
						<br>
						<br>Please remember that this waiting period is generally
regarded as the most stressful time during the whole transplant process.
If you need assistance, your transplant Social Worker
remains available. You will also be scheduled for
annual Social Work follow-up appointments should you remain listed for an extended
period. At any point you are welcome to attend the <i>Liver
Transplant Support Group. </i>It meets bimonthly at the Medical Center and is open to pre-transplant
candidates, post liver transplant patients, their families, and/or
designated support persons. These is also a <i>Transplant Caregivers Support</i> group that meets once a month for all organ transplant caregivers helping patients at UWMC. Please contact your designated Social
Worker for the group schedules or more information.
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact the liver transplant coordinator at 206-598-0554.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
                        <br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
                        
						<br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-0554. 
						
						<%Elseif Request.QueryString("Type")="Status7" then%>
						This letter is to inform you that the Transplant Selection Committee has reviewed your transplant candidacy and has placed you on hold (status 7) for transplant on <%=objRS("StartDate")%>.
											
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtInactive"))>0 then response.Write Replace(Request.Form("txtInactive"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Status7" method=post name=frmDisplay ID="Form5">
							<input type="hidden" name="Action" value="Update" ID="Hidden4">
							<br><br><textarea rows=6 cols=100 name="txtInactive" ID="Textarea4"></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit4"></form>
						<%end If%>
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact the liver transplant coordinator at 206-598-0554.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
						<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator at 206-598-0554 with any questions or concerns.
													
							
						<%Elseif Request.QueryString("Type")="Delist" then%>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtInactive"))>0 then response.Write"<br>"&Replace(Request.Form("txtInactive"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Delist" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" ID="Hidden1">
							<br><br><textarea rows=6 cols=100 name="txtInactive" ID="Textarea1">Your case was presented at the Transplant Selection Committee on <%=objRS("StopDate")%>. Based on the deterioration of your medical status, it was the consensus of your medical team that you are medically too ill for transplant. You were therefore delisted from the UNOS Transplant Waitlist on <%=objRS("StopDate")%>.</textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						<br>
						<br>Please know that there are other transplant centers in the United States available to you. Please contact us if you would like your medical records sent to other transplant centers.
						<br> 
						<br>We recommend that you continue to see your primary care provider with regular follow-ups every 6 months including abdominal CT scans to screen for hepatocellular carcinoma. Please do not hesitate to contact us at 206-598-0554 with any questions or concerns. 
						<br>
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact the liver transplant coordinator at 206-598-0554.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
						<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
						patients by UNOS and the Organ Procurement and Transplantation Network.
								
						<%Elseif Request.QueryString("Type")="Relist" then%>
						
						<br><b>This is to confirm that as of <%=objRS("StartDate")%>, you have been reactivated on the waiting list for a liver transplant at the University of Washington Medical Center. Your MELD score with UNOS is <%=objRS("MELDScore")%>.</b>
						The protocol states that you will need to be re-certified every <%if objRS("MELDScore")>=25 then response.write "7"%><%if objRS("MELDScore")<=24 and objRS("MELDScore")>=19 then response.write "30"%><%if objRS("MELDScore")<=18 then response.write "90"%> days.
						You will receive notification along with a lab slip by mail when your due date is approaching.
						<br>
						<br><b>When a donor liver becomes available, it is imperative to be able to reach you at any given moment.</b> We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you  have a cell phone, always keep it with you and
						make sure it is charged at all times. Also, if you ever need to travel, contact your transplant coordinator in advance so that we know not to call you during that time.
						<br>
						<br>Please remember that this waiting period is generally
regarded as the most stressful time during the whole transplant process.
Maintaining your physical and emotional health is extremely important to us.
Communicate any changes in your medical condition to us as soon as possible. If
you are evaluated in an emergency room or hospitalized for any reason, please
remind your doctor to send records of your evaluation to the transplant center,
as it may affect your status on the list. 
						<br><br>
If you need assistance, your transplant Social Worker
remains available via telephone. You will also be scheduled for
annual Social Work follow-ups should you remain listed for an extended
period. At any point you are welcome to attend the <i>Liver
Transplant Support Group. </i>It meets bimonthly at the Medical Center and is open to pre-transplant
candidates, post liver transplant patients, their families, and/or
designated support persons. Please contact your designated Social
Worker for the group schedules or more information.
                        <br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact the liver transplant coordinator at 206-598-0554.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
						<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
						<br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-0554. 
						
							
						<%End IF%>
						<br>
						
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b>Liver Transplant Selection Committee
						<br>University of Washington Medical Center
						<br>Liver Transplant Program</b>
						</font>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<%If not Request.QueryString("Type")="Recert"  then
						Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
							End If%>
				
				<%If 	Request.QueryString("Type")="Recert"  then%>
				
				<br><p style="page-break-before: always">
				</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br>
						<br>
						While you are waiting on the liver transplant list at the University of Washington Medical Center, the liver transplant team would like to remind you of the following:
<br>
<br>
1.  Always call your nurse coordinator if you become <b>hospitalized</b>. This helps to ensure good communication and better coordination of your health care needs between all outside healthcare facilities and the University of Washington.
<br>
<br>
2.  Notify your nurse coordinator if you receive a <b>blood transfusion</b>.  Blood transfusions need to be documented in our system so that we can determine if additional blood testing needs to be done with your local provider or when you return to the UWMC for your next follow-up appointment.
<br>
<br>
3. Remember that <b>preventative medicine check-ups</b> are your responsibility.  All patients need to maintain yearly dental exams.   Patients older than 50 years will need periodic colonoscopy screening - per the recommendations of your local gastroenterologist.  Women will need yearly PAP smears and Mammograms.  Contact your local provider to find out if you are due for any of these tests, and please ask your local doctor to have these reports FAXed to us at 206-598-5334.

<br>
<br>

We appreciate your attention to this matter.  For any medical questions please contact your transplant coordinator, Stephanie Hager, RN at 206-598-0554. 
<br>
<br>
<br>
Sincerely, 
<br>
<br>
<br>
<b>Liver Transplant Program
<br>
University of Washington Medical Center </b>

				
				<%end If %>
				<%' *******************************************************************************************************
					'  if the organ is Intestine
					' *******************************************************************************************************	
				elseif objRS("Organ")="Intestine" then	%>
								
					<p>
					<%						
						If Request.QueryString("Type")="List" then %>
						
						<br><b>This is to confirm that as of <%=objRS("StartDate")%>, your name has been placed on the waiting list for a intestine transplant at the University of Washington Medical Center.</b>
						
						<br>
						<br><b>When a donor intestine becomes available, it is imperative to be able to reach you at any given moment.</b> We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you  have a cell phone, always keep it with you and
						make sure it is charged at all times. Also, if you ever need to travel, contact your transplant coordinator in advance so that we know not to call you during that time.
						<br>
						<br>Please remember that this waiting period is generally
regarded as the most stressful time during the whole transplant process.
Maintaining your physical and emotional health is extremely important to us.
Communicate any changes in your medical condition to us as soon as possible. If
you are evaluated in an emergency room or hospitalized for any reason, please
remind your doctor to send records of your evaluation to the transplant center,
as it may affect your status on the list. 
						<br><br>
If you need assistance, your transplant Social Worker
remains available via telephone. You will also be scheduled for
annual Social Work follow-ups should you remain listed for an extended
period. At any point you are welcome to attend the <i>Transplant Caregivers
Support</i> group that meets once a month for all organ transplant caregivers
helping patients at UWMC. Please contact your designated Social
Worker for group schedules or more information.
						
<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a intestine transplant coordinator at 206-598-4506.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
						<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
                <br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-4506. 
						
						<%Elseif Request.QueryString("Type")="Status7" then%>
						This letter is to inform you that the Transplant Selection Committee has reviewed your transplant candidacy and has placed you on hold (status 7) for transplant on <%=objRS("StartDate")%>.
											
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtInactive"))>0 then response.Write Replace(Request.Form("txtInactive"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Status7" method=post name=frmDisplay ID="Form3">
							<input type="hidden" name="Action" value="Update" ID="Hidden3">
							<br><br><textarea rows=6 cols=100 name="txtInactive" ID="Textarea3"></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit3"></form>
						<%end If%>
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a intestine transplant coordinator at 206-598-4506.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
                        <br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
                        
							<br>
						<br>Please do not hesitate to contact your transplant coordinator at 206-598-4506 with any questions or concerns.
												
							
						<%Elseif Request.QueryString("Type")="Delist" then%>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtInactive"))>0 then response.Write"<br>"&Replace(Request.Form("txtInactive"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Delist" method=post name=frmDisplay ID="Form4">
							<input type="hidden" name="Action" value="Update" ID="Hidden5">
							<br><br><textarea rows=6 cols=100 name="txtInactive" ID="Textarea5">Your case was presented at the Transplant Selection Committee on <%=objRS("StopDate")%>.</textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit5"></form>
						<%end If%>
						<br>
						<br>Please know that there are other transplant centers in the United States available to you. Please contact us if you would like your medical records sent to other transplant centers.
						<br> 
						<br>We recommend that you continue to see your primary care provider with regular follow-ups. Please do not hesitate to contact us at 206-598-4506 with any questions or concerns. 
						<br>
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a intestine transplant coordinator at 206-598-4506.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
                        <br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
						patients by UNOS and the Organ Procurement and Transplantation Network.
						
								
						<%Elseif Request.QueryString("Type")="Relist" then%>
						
						<br><b>This is to confirm that as of <%=objRS("StartDate")%>, you have been reactivated on the waiting list for a intestine transplant at the University of Washington Medical Center.</b>
						
						<br>
						<br><b>When a donor intestine becomes available, it is imperative to be able to reach you at any given moment.</b> We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you  have a cell phone, always keep it with you and
						make sure it is charged at all times. Also, if you ever need to travel, contact your transplant coordinator in advance so that we know not to call you during that time.
						<br>
						<br>Please remember that this waiting period is generally
regarded as the most stressful time during the whole transplant process.
Maintaining your physical and emotional health is extremely important to us.
Communicate any changes in your medical condition to us as soon as possible. If
you are evaluated in an emergency room or hospitalized for any reason, please
remind your doctor to send records of your evaluation to the transplant center,
as it may affect your status on the list. 
						<br><br>
If you need assistance, your transplant Social Worker
remains available via telephone. You will also be scheduled for
annual Social Work follow-ups should you remain listed for an extended
period. At any point you are welcome to attend the <i>Transplant Caregivers
Support</i> group that meets once a month for all organ transplant caregivers
helping patients at UWMC. Please contact your designated Social
Worker at 206-598-4506 for group schedules or more information.
						
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a intestine transplant coordinator at 206-598-4506.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Intestine Care Line has established on-call coverage plan which
provides coverage for the liver/intestine/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.
<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
<br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-4506. 
						
							
						<%End IF%>
						<br>
						
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b>Intestine Transplant Selection Committee
						<br>University of Washington Medical Center
						<br>Intestine Transplant Program</b>
						</font>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<%If not Request.QueryString("Type")="Recert"  then
						Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
							End If%>
				
					
						
				
						
				<%	' *******************************************************************************************************
					'  if the organ is KP
					' *******************************************************************************************************	
				else
				
				
				            Set objCmd2 = Server.CreateObject("ADODB.command")
					        Set objParm2 = Server.CreateObject("ADODB.Parameter")
					        Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "LetterPatient"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")


					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
					<p>
					
					<%if Request.QueryString("Type")="Delist" then%>
						
						<br>The transplant physicians have reviewed your medical records and determined that you are no longer a candidate for kidney transplant. You have been removed from the UNOS deceased donor waitlist at the University of Washington. Your risk of transplant surgery and immunosuppression outweigh the benefit due to multiple medical co-morbidities including:
						<br>
						<br>Even though our program does not feel that transplant is a safe treatment for you now, it is possible that another program may feel differently.  You have the option of obtaining a second opinion at another transplant program.  While you are searching for another possible program, you will remain on hold on the UNOS waitlist for 3 months.  You will continue to gain time, but will not receive organ offers while on hold.  If you do not transfer your wait time to another transplant center within the three months, we will notify you that your name will be taken off the transplant waiting list.
						<br>
						<br>We understand that this is a difficult time for you, but transplant is not the optimal treatment for all patients with kidney failure.  Due to your high risk for complications, the physicians feel you will do better on dialysis.  Our transplant team supports the best treatment plan for you as an individual.
						<br>
						<br><b>For your information:</b>
						<ul><li>In compliance with UNOS Bylaws, the University of Washington Medical
                                Center Kidney Care Line has established on-call coverage plan which
                                provides coverage for the liver/kidney transplant programs, including
                                transplant surgeon and transplant physician support and availability for
                                365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                                schedule provides for a transplant surgeon and a transplant physician to
                                be on the premises within one hour ground transportation time to address
                                urgent patient issues and facilitate organ acceptance, procurement, and
                                implantation. </li>
						<li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                                    patients by UNOS and the Organ Procurement and Transplantation Network.</li>
                        </ul>
                        <br>
						<p>Please feel free to contact the transplant team with any questions.  Your Transplant Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, <%=objRS2("Prefixe")%> can be reached at <%=objRS2("Phone")%>.
						<br> 
						<br>Sincerely,
						<br>
						<br>
						
						
						<br>Transplant Team
						<br>UWMC Transplant Services
						
						
						<br>
						<br>
						
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<br>
						<%if Len(objRS2("Center"))>0 then %>
						<br><%=objRS2("Center")%>
						<br><%=objRS2("DialysisAddress")%>
						<br><%=objRS2("DialysisCity")&" "&objRS2("DialysisState")&"  "&objRS2("DialysisZip")%>
						<%if InStr(objRS2("ShortName"),"NKC") then %>
							<i><br>Mailing Address: NWKC SeaTac Pavilion Attn: HIM
							<br>17900 International Blvd. S.
							<br>SeaTac, WA 98188
							<br>Fax: 206-901-8722</i>
						<%end if %>
						<%end if %>
				
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
						
				    elseif Request.QueryString("Type")="TransferPostTx" then%>
						
						<br>We hope this letter finds you well. Thank you for notifying our program of your recent kidney transplant. Congratulations and we wish you the very best! Due to your recent kidney transplant, <b>you have been removed from the UNOS deceased donor waitlist at the University of Washington.</b>
						<br>
						
						<br>
						
                        <br>
						<p>Please feel free to contact the transplant team with any questions.  Your Transplant Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, <%=objRS2("Prefixe")%> can be reached at <%=objRS2("Phone")%>.
						<br> 
						<br>Sincerely,
						<br>
						<br>
						
						
						<br>Transplant Team
						<br>UWMC Transplant Services
						
						
						<br>
						<br><b>For your information:</b>
						<ul><li>In compliance with UNOS Bylaws, the University of Washington Medical
                                Center Kidney Care Line has established on-call coverage plan which
                                provides coverage for the liver/kidney transplant programs, including
                                transplant surgeon and transplant physician support and availability for
                                365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                                schedule provides for a transplant surgeon and a transplant physician to
                                be on the premises within one hour ground transportation time to address
                                urgent patient issues and facilitate organ acceptance, procurement, and
                                implantation. </li>
						<li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                                    patients by UNOS and the Organ Procurement and Transplantation Network.</li>
                        </ul>
						
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<br>
						<%if Len(objRS2("Center"))>0 then %>
						<br><%=objRS2("Center")%>
						<br><%=objRS2("DialysisAddress")%>
						<br><%=objRS2("DialysisCity")&" "&objRS2("DialysisState")&"  "&objRS2("DialysisZip")%>
						<%if InStr(objRS2("ShortName"),"NKC") then %>
							<i><br>Mailing Address: NWKC SeaTac Pavilion Attn: HIM
							<br>17900 International Blvd. S.
							<br>SeaTac, WA 98188
							<br>Fax: 206-901-8722</i>
						<%end if %>
						<%end if %>
				
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
							
					 elseif Request.QueryString("Type")="TransferWT" then%>
						
						<br>We have received notification from UNOS that your accumulated waiting time on the kidney transplant list from ___ has been transferred to University of Washington. Your University of Washington wait time qualifying start date was adjusted to____.
						<br>
						
						<br>
						
                        <br>
						<p>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, <%=objRS2("Prefixe")%> with any questions or concerns at <%=objRS2("Phone")%>.
						<br> 
						<br>Sincerely,
						<br>
						<br>
						
						
						<br>Transplant Team
						<br>UWMC Transplant Services
						
						
						<br>
						<br><b>For your information:</b>
						<ul><li>In compliance with UNOS Bylaws, the University of Washington Medical
                                Center Kidney Care Line has established on-call coverage plan which
                                provides coverage for the liver/kidney transplant programs, including
                                transplant surgeon and transplant physician support and availability for
                                365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                                schedule provides for a transplant surgeon and a transplant physician to
                                be on the premises within one hour ground transportation time to address
                                urgent patient issues and facilitate organ acceptance, procurement, and
                                implantation. </li>
						<li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                                    patients by UNOS and the Organ Procurement and Transplantation Network.</li>
                        </ul>
						
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<br>
						<%if Len(objRS2("Center"))>0 then %>
						<br><%=objRS2("Center")%>
						<br><%=objRS2("DialysisAddress")%>
						<br><%=objRS2("DialysisCity")&" "&objRS2("DialysisState")&"  "&objRS2("DialysisZip")%>
						<%if InStr(objRS2("ShortName"),"NKC") then %>
							<i><br>Mailing Address: NWKC SeaTac Pavilion Attn: HIM
							<br>17900 International Blvd. S.
							<br>SeaTac, WA 98188
							<br>Fax: 206-901-8722</i>
						<%end if %>
						<%end if %>
				
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
							
					
					elseif Request.QueryString("Type")="Transfer" then%>
						
						<br>We have received notification that you have been accepted at another transplant center and your accumulated waiting time on the kidney transplant list has been transferred. We are required to inform you, that you have been delisted from the waitlist at the University of Washington Medical Center.
						<br>
						
						<br>
						
                        <br>
						<p>Please feel free to contact the transplant team with any questions.  Your Transplant Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, <%=objRS2("Prefixe")%> can be reached at <%=objRS2("Phone")%>.
						<br> 
						<br>Sincerely,
						<br>
						<br>
						
						
						<br>Transplant Team
						<br>UWMC Transplant Services
						
						
						<br>
						<br><b>For your information:</b>
						<ul><li>In compliance with UNOS Bylaws, the University of Washington Medical
                                Center Kidney Care Line has established on-call coverage plan which
                                provides coverage for the liver/kidney transplant programs, including
                                transplant surgeon and transplant physician support and availability for
                                365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                                schedule provides for a transplant surgeon and a transplant physician to
                                be on the premises within one hour ground transportation time to address
                                urgent patient issues and facilitate organ acceptance, procurement, and
                                implantation. </li>
						<li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                                    patients by UNOS and the Organ Procurement and Transplantation Network.</li>
                        </ul>
						
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<br>
						<%if Len(objRS2("Center"))>0 then %>
						<br><%=objRS2("Center")%>
						<br><%=objRS2("DialysisAddress")%>
						<br><%=objRS2("DialysisCity")&" "&objRS2("DialysisState")&"  "&objRS2("DialysisZip")%>
						<%if InStr(objRS2("ShortName"),"NKC") then %>
							<i><br>Mailing Address: NWKC SeaTac Pavilion Attn: HIM
							<br>17900 International Blvd. S.
							<br>SeaTac, WA 98188
							<br>Fax: 206-901-8722</i>
						<%end if %>
						<%end if %>
				
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
						
					Else%>
					
							<%If Request.QueryString("Type")="List" then 
							
							%>
						
						Thank you for choosing the University of Washington for your transplant evaluation. This is to confirm that as of <%=objRS("StartDate")%>, your name has been placed
						on the active UNOS waiting list for a <%=objRS2("Organ")%> transplant at the University of Washington Medical Center. 
						<br>
						<br>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, with any questions or concerns at <%=objRS2("Phone")%>. 
						<br>
						<br>Below are your responsibilities while you are waiting:
						<br>
						<br><b>When to notify the transplant center:</b>
						<ul>
						<li>If you change your address or telephone number - <b>When a donor <%=objRS2("Organ")%> becomes available, it is imperative to be able to reach you at any given moment. Please make sure that you always answer your phone, especially in the middle of the night.</b></li>
						<li>If you are hospitalized or have a serious infection.</li>
						<li>If you begin dialysis or change dialysis center or schedule.</li>
						<%If objRS2("Gender")="F" then Response.write "<li>If you become pregnant.</li>"%>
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
						<b>For your information:</b>
						<ul>
						<li>If you have internet access, you may find helpful information on the UNOS website at http://unos.org/</li>
						<li>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age,
						that your outcome would be significantly better from a living donor.  If you would like us to forward information about our living donor program to you or someone you know please contact us.
						We can be reached at <%=objRS2("Phone")%> if you have any questions.</li>
						<li>Although you are now listed for transplantation at the University of 
						Washington Medical Center you also have the option to be listed  at other 
						centers.  Listing at other centers in the Seattle or Spokane area will not 
						change your waiting time as all of these programs have patients on the same 
						list.  Listing however at programs in other regions of the country may 
						change your waiting time.  You may check the UNOS website at http://unos.org to 
						determine the waiting times for different regions of the country.  Listing at 
						other programs in other areas of the country may require that you be able to go 
						to the programs in that area for evaluation.</li>
						<li>In compliance with UNOS Bylaws, the University of Washington Medical
                        Center Kidney Care Line has established on-call coverage plan which
                        provides coverage for the liver/kidney transplant programs, including
                        transplant surgeon and transplant physician support and availability for
                        365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                        schedule provides for a transplant surgeon and a transplant physician to
                        be on the premises within one hour ground transportation time to address
                        urgent patient issues and facilitate organ acceptance, procurement, and
                        implantation.</li>
					    <li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                        patients by UNOS and the Organ Procurement and Transplantation Network.</li>
						</ul>
						
						<p>
						
						
						<%ElseIf Request.QueryString("Type")="ListStatus7" then 
							
							%>
						Thank you for choosing the University of Washington for your transplant evaluation. This is to confirm that as of <%=objRS("StartDate")%>, your name has been placed
						on the UNOS waiting list on <u><i><b>hold pending</b></i></u>, for a <%=objRS2("Organ")%> transplant at the University of Washington Medical Center. 
						<i><b><u>While your status is "hold" you will gain time on the wait list, we are able to work up living donors, but you will not receive any deceased donor organ offer.</u></b></i>
						<br>
						<br>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, with any questions or concerns at <%=objRS2("Phone")%>. 
						<br>
						<br>Below are your responsibilities while you are waiting:
						<br>
						<br><b>When to notify the transplant center:</b>
						<ul>
						<li>If you change your address or telephone number - <b>When a donor <%=objRS2("Organ")%> becomes available, it is imperative to be able to reach you at any given moment. Please make sure that you always answer your phone, especially in the middle of the night.</b></li>
						<li>If you are hospitalized or have a serious infection.</li>
						<li>If you begin dialysis or change dialysis center or schedule.</li>
						<%If objRS2("Gender")="F" then Response.write "<li>If you become pregnant.</li>"%>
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
						<b>For your information:</b>
						<ul>
						<li>If you have internet access, you may find helpful information on the UNOS website at http://unos.org</li>
						<li>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age,
						that your outcome would be significantly better from a living donor.  If you would like us to forward information about our living donor program to you or someone you know please contact us.
						We can be reached at <%=objRS2("Phone")%> if you have any questions.</li>
						<li>Although you are now listed for transplantation at the University of 
						Washington Medical Center you also have the option to be listed  at other 
						centers.  Listing at other centers in the Seattle or Spokane area will not 
						change your waiting time as all of these programs have patients on the same 
						list.  Listing however at programs in other regions of the country may 
						change your waiting time.  You may check the UNOS website at http://unos.org to 
						determine the waiting times for different regions of the country.  Listing at 
						other programs in other areas of the country may require that you be able to go 
						to the programs in that area for evaluation.</li>
						<li>In compliance with UNOS Bylaws, the University of Washington Medical
                        Center Kidney Care Line has established on-call coverage plan which
                        provides coverage for the liver/kidney transplant programs, including
                        transplant surgeon and transplant physician support and availability for
                        365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                        schedule provides for a transplant surgeon and a transplant physician to
                        be on the premises within one hour ground transportation time to address
                        urgent patient issues and facilitate organ acceptance, procurement, and
                        implantation.</li>
					    <li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                        patients by UNOS and the Organ Procurement and Transplantation Network.</li>
						</ul>
						
						<p>
						
							
										
						<%ElseIf Request.QueryString("Type")="List20" then 
							
							%>
						Thank you for choosing the University of Washington for your transplant evaluation. This is to confirm that as of <%=objRS("StartDate")%>, your name has been placed
						on the active UNOS waiting list on hold pending completion of your work up and <i><b><u>documentation of a creatinine clearance or Glomerular Filtration Rate (GFR) less than or equal to 20 ml/min. Please note that you will only be gaining time on the UNOS
						waiting list starting on the date of the qualifying lab result. Make certain that your lab results are forwarded to me at 206-598-2201. This way we can ensure a timely adjustment of your listing status so your wait time accrual can commence.</u></b></i>
						<br>
						<br>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, with any questions or concerns at <%=objRS2("Phone")%>. 
						<br>
						<br>Below are your responsibilities while you are waiting:
						<br>
						<br><b>When to notify the transplant center:</b>
						<ul>
						<li>If you change your address or telephone number - <b>When a donor <%=objRS2("Organ")%> becomes available, it is imperative to be able to reach you at any given moment. Please make sure that you always answer your phone, especially in the middle of the night.</b></li>
						<li>If you are hospitalized or have a serious infection.</li>
						<li>If you begin dialysis or change dialysis center or schedule.</li>
						<%If objRS2("Gender")="F" then Response.write "<li>If you become pregnant.</li>"%>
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
						<b>For your information:</b>
						<ul>
						<li>If you have internet access, you may find helpful information on the UNOS website at http://unos.org</li>
						<li>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age,
						that your outcome would be significantly better from a living donor.  If you would like us to forward information about our living donor program to you or someone you know please contact us.
						We can be reached at <%=objRS2("Phone")%> if you have any questions.</li>
						<li>Although you are now listed for transplantation at the University of 
						Washington Medical Center you also have the option to be listed  at other 
						centers.  Listing at other centers in the Seattle or Spokane area will not 
						change your waiting time as all of these programs have patients on the same 
						list.  Listing however at programs in other regions of the country may 
						change your waiting time.  You may check the UNOS website at http://unos.org to 
						determine the waiting times for different regions of the country.  Listing at 
						other programs in other areas of the country may require that you be able to go 
						to the programs in that area for evaluation.</li>
						<li>In compliance with UNOS Bylaws, the University of Washington Medical
                        Center Kidney Care Line has established on-call coverage plan which
                        provides coverage for the liver/kidney transplant programs, including
                        transplant surgeon and transplant physician support and availability for
                        365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                        schedule provides for a transplant surgeon and a transplant physician to
                        be on the premises within one hour ground transportation time to address
                        urgent patient issues and facilitate organ acceptance, procurement, and
                        implantation.</li>
					    <li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                        patients by UNOS and the Organ Procurement and Transplantation Network.</li>
						</ul>
						
						<p>
						
						
						<%elseif Request.QueryString("Type")="Status7" then%>
						Thank you for choosing the University of Washington for your transplant evaluation. Your current transplant listing status has been changed to "Temporary Hold". <b>Your name is still on the transplant wait list but you will not be called for organ offers. You will continue to accrue wait time while you are on hold. You do not need to send in your monthly sampler while on hold.</b><br>The reason for the change is:
											
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtInactive"))>0 then response.Write Replace(Request.Form("txtInactive"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Status7" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" ID="Hidden2">
							<br><br><textarea rows=6 cols=100 name="txtInactive" ID="Textarea2"></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit2"></form>
						<%end If%>
						<br>
						<br>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, with any questions or concerns at <%=objRS2("Phone")%>. 
						<p>
						<br><br>
						<b>For your information:</b>
						<ul>
						<li>If you have internet access, you may find helpful information on the UNOS website at http://unos.org</li>
						<li>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age,
						that your outcome would be significantly better from a living donor.  If you would like us to forward information about our living donor program to you or someone you know please contact us.
						We can be reached at <%=objRS2("Phone")%> if you have any questions.</li>
						<li>Although you are now listed for transplantation at the University of 
						Washington Medical Center you also have the option to be listed  at other 
						centers.  Listing at other centers in the Seattle or Spokane area will not 
						change your waiting time as all of these programs have patients on the same 
						list.  Listing however at programs in other regions of the country may 
						change your waiting time.  You may check the UNOS website at http://unos.org to 
						determine the waiting times for different regions of the country.  Listing at 
						other programs in other areas of the country may require that you be able to go 
						to the programs in that area for evaluation.</li>
						<li>In compliance with UNOS Bylaws, the University of Washington Medical
                        Center Kidney Care Line has established on-call coverage plan which
                        provides coverage for the liver/kidney transplant programs, including
                        transplant surgeon and transplant physician support and availability for
                        365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                        schedule provides for a transplant surgeon and a transplant physician to
                        be on the premises within one hour ground transportation time to address
                        urgent patient issues and facilitate organ acceptance, procurement, and
                        implantation.</li>
					    <li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                        patients by UNOS and the Organ Procurement and Transplantation Network.</li>
						</ul>
						
						<p>
						
							
																		
						<%Elseif Request.QueryString("Type")="Relist" then%>
						
						Thank you for choosing the University of Washington for your transplant evaluation. <b>This is to confirm that as of <%=objRS("StartDate")%>, your status has been changed to active on the waiting list for a <%=objRS("Organ")%> transplant at the University of Washington Medical Center.</b>
						<br>
						<br>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator <%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, with any questions or concerns at <%=objRS2("Phone")%>. 
						
						<br>
						<br>Below are your responsibilities while you are waiting:
						<br>
						<br><b>When to notify the transplant center:</b>
						<ul>
						<li>If you change your address or telephone number - <b>When a donor <%=objRS2("Organ")%> becomes available, it is imperative to be able to reach you at any given moment. Please make sure that you always answer your phone, especially in the middle of the night.</b></li>
						<li>If you are hospitalized or have a serious infection.</li>
						<li>If you begin dialysis or change dialysis center or schedule.</li>
						<%If objRS2("Gender")="F" then Response.write "<li>If you become pregnant.</li>"%>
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
						<b>For your information:</b>
						<ul>
						<li>If you have internet access, you may find helpful information on the UNOS website at http://unos.org</li>
						<li>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age,
						that your outcome would be significantly better from a living donor.  If you would like us to forward information about our living donor program to you or someone you know please contact us.
						We can be reached at <%=objRS2("Phone")%> if you have any questions.</li>
						<li>Although you are now listed for transplantation at the University of 
						Washington Medical Center you also have the option to be listed  at other 
						centers.  Listing at other centers in the Seattle or Spokane area will not 
						change your waiting time as all of these programs have patients on the same 
						list.  Listing however at programs in other regions of the country may 
						change your waiting time.  You may check the UNOS website at http://unos.org to 
						determine the waiting times for different regions of the country.  Listing at 
						other programs in other areas of the country may require that you be able to go 
						to the programs in that area for evaluation.</li>
						<li>In compliance with UNOS Bylaws, the University of Washington Medical
                        Center Kidney Care Line has established on-call coverage plan which
                        provides coverage for the liver/kidney transplant programs, including
                        transplant surgeon and transplant physician support and availability for
                        365 days a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
                        schedule provides for a transplant surgeon and a transplant physician to
                        be on the premises within one hour ground transportation time to address
                        urgent patient issues and facilitate organ acceptance, procurement, and
                        implantation.</li>
					    <li>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
                        patients by UNOS and the Organ Procurement and Transplantation Network.</li>
						</ul>
						
						<p>
							
						<%End IF%>
						<br>
						
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, <%=objRS2("Prefixe")%>
						<br><%=objRS2("Title")%>
						<br>UWMC Transplant Services
						<br>Phone: <%=objRS2("Phone")%> Fax: <%=objRS2("Fax")%>
						
						
                        
						<br>
						<br>
						
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>, DOB: <%=objRS("DOB")%>)
						<br>
						<%if Len(objRS2("Center"))>0 then %>
						<br><%=objRS2("Center")%>
						<br><%=objRS2("DialysisAddress")%>
						<br><%=objRS2("DialysisCity")&" "&objRS2("DialysisState")&"  "&objRS2("DialysisZip")%>
						<%if InStr(objRS2("ShortName"),"NKC") then %>
							<i><br>Mailing Address: NWKC SeaTac Pavilion Attn: HIM
							<br>17900 International Blvd. S.
							<br>SeaTac, WA 98188
							<br>Fax: 206-901-8722</i>
						<%end if %>
						<%end if %>
				
						
						<%If not Request.QueryString("Type")="Recert"  then
						Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
							End If
					End If		
							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing%>
							
							<hr>
					
				<%end If%>
				
				
				<p style="page-break-before: always">
			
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
						
					
				<%	
			
				
				End If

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
