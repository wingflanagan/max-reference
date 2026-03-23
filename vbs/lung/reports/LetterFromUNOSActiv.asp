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
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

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
						<br>Your MELD score will need to be re-certified by <b><%=objRS("RecertDate")%></b>. Please take the enclosed lab slip either to your local physician's office <b>OR</b> here to the UW Medicine outpatient laboratory and have laboratory testing done anytime
						between <%=objRS("TestStartDate")%> and <%=objRS("TestEndDate")%>. This is to accommodate for the turn around time for the results and the time it takes to have the results faxed to our office.
						<br>
						<br><b>Please contact our Office Assistant, Annie Otto, at 206-598-1653 to confirm that you have received this notice AND to let her know what day you will be going in for labs and the location of the lab draw.</b> If your labs are not received within 48 hours of the day they are drawn, we may not be able
						to use them to re-certify you. This is why it is important to call us to let us know what day you will be going in for labs and the location of the lab draw.
						<br>
						<br>Please have lab results faxed to 206-598-5334. If the lab results are not entered into UNOS by the due date, <u><i>your score will automatically decrease and your status will be lowered.</i></u>
						<br>
						<br>For any medical questions please contact your transplant coordinator, <%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%> at <%=objRS("Phone")%>.
						<br />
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
designated support persons. There is also a <i>Transplant Caregivers
Support</i> group that meets once a month for all organ transplant caregivers
helping patients at UWMC. Please contact your designated Social
Worker at 206-598-6700 for group schedules or more information.
						<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
						<br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-6700.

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
						<br>Please do not hesitate to contact your transplant coordinator at 206-598-6700 with any questions or concerns.
						<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.


						<%Elseif Request.QueryString("Type")="Delist" then%>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtInactive"))>0 then response.Write"<br>"&Replace(Request.Form("txtInactive"),vbCrLf,"<BR>")%>
						<%else%>
							<form action="LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Delist" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" ID="Hidden1">
							<br><br><textarea rows=6 cols=100 name="txtInactive" ID="Textarea1">Your case was presented at the Transplant Selection Committee on <%=objRS("StopDate")%>.</textarea>
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						<br>
						<br>Please know that there are other transplant centers in the United States available to you. Please contact us if you would like your medical records sent to other transplant centers.
						<br>
						<br>We recommend that you continue to see your primary care provider with regular follow-ups every 6 months including abdominal CT scans to screen for hepatocellular carcinoma. Please do not hesitate to contact us at 206-598-6700 with any questions or concerns.
						<br>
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
designated support persons. There is also a <i>Transplant Caregivers
Support</i> group that meets once a month for all organ transplant caregivers
helping patients at UWMC. Please contact your designated Social
Worker at 206-598-6700 for group schedules or more information.
						<br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
						<br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-6700.


						<%End IF%>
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
						than one transplant center at the same time.You also have the option to transfer your primary waiting time to another
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 206-598-6700.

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
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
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
						<br />
						<br />
						<br />
						While you are waiting on the liver transplant list at the University of Washington Medical Center, the liver transplant team would like to remind you of the following:
<br />
<br />
1.  Always call your nurse coordinator if you become <b>hospitalized</b>. This helps to ensure good communication and better coordination of your health care needs between all outside healthcare facilities and the University of Washington.
<br />
<br />
2.  Notify your nurse coordinator if you receive a <b>blood transfusion</b>.  Blood transfusions need to be documented in our system so that we can determine if additional blood testing needs to be done with your local provider or when you return to the UW Medicine for your next follow-up appointment.
<br />
<br />
3. Remember that <b>preventative medicine check-ups</b> are your responsibility.  All patients need to maintain yearly dental exams.   Patients older than 50 years will need periodic colonoscopy screening - per the recommendations of your local gastroenterologist.  Women will need yearly PAP smears and Mammograms.  Contact your local provider to find out if you are due for any of these tests, and please ask your local doctor to have these reports FAXed to us at 206-598-5334.

<br />
<br />

We appreciate your attention to this matter.  For any medical questions please contact your transplant coordinator, Stephanie Hager, RN at 206-598-0554.
<br />
<br />
<br />
Sincerely,
<br />
<br />
<br />
<b>Liver Transplant Program
<br />
University of Washington Medical Center </b>


				<%end If %>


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

						<br>
						<br>The transplant physicians have reviewed your medical records and determined that you are no longer a candidate for kidney transplant.  Your risk of transplant surgery and immunosuppression outweigh the benefit due to multiple medical co-morbidities including:
						<br />
						<br />Even though our program does not feel that transplant is a safe treatment for you now, it is possible that another program may feel differently.  You have the option of obtaining a second opinion at another transplant program.  While you are searching for another possible program, you will remain on hold on the UNOS waitlist for 3 months.  You will continue to gain time, but will not receive organ offers while on hold.  If you do not transfer your wait time to another transplant center within the three months, we will notify you that your name will be taken off the transplant waiting list.
						<br />
						<br />We understand that this is a difficult time for you, but transplant is not the optimal treatment for all patients with kidney failure.  Due to your high risk for complications, the physicians feel you will do better on dialysis.  Our transplant team supports the best treatment plan for you as an individual.
						<br />
						<br />Please feel free to contact the transplant team with any questions.  Your Transplant Coordinator can be reached at 206-598-6994.
						<br>
						<br />Sincerely,
						<br />
						<br />

						<table>
						<tr><td><img src="DavisSignature.jpg"></td>
						    <td></td>
						</tr>
						<tr><td>Connie Davis, MD</td>
						    <td>Stephen Rayhill, MD</td>
						</tr>
						</table>

						<br /><br />Representatives of University of Washington Medical Center Transplant Team



					<%Else%>

							<%If Request.QueryString("Type")="List" then

							%>

						<br>
						<br>You have been approved on <%=objRS("StartDate")%> for <%=objRS2("Organ")%> transplant at the University of Washington Medical Center and your name has been placed
						on the active UNOS waiting list. You meet the criteria for <%=objRS2("Organ")%> transplant as determined by review of your heart, blood vessels, infection history, cancer evaluation,
						blood work, and physical examination performed at the University of Washington Medical Center.
						<br>
						<br>It is unknown how long the wait for an organ can be. This waiting period is generally regarded as the most stressful time during the transplant process. Maintaining your physical and emotional health is extremely important to us and we encourage you to live and travel
						normally during this time. Please refer to your transplant guidebook for tips to help you during the wait.
						<br>
						<br><b>When a donor <%=objRS2("Organ")%> becomes available, it is imperative to be able to reach you at any given moment.</b>
						We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you have a cell phone, always keep it with you and make sure it is charged at all times.
						Also, if you ever need to travel, contact me in advance so that we have additional contact numbers or we know not to call you during that time.
						<br>
						<br>Please notify me if you change your insurance, move, change your mailing address, phone numbers, change your dialysis center or schedule, become ill
						or require hospitalization, receive a blood transfusion, <%If objRS2("Gender")="F" then Response.write "become pregnant, "%>. You may reach me at <%=objRS2("Phone")%>.
						You can leave a message on my voice mail of your changes. Or my fax number is <%=objRS2("Fax")%>. Also, please feel free to call any of the transplant team members any time
						if you have a question.
						<br>
						<br>While on the list, you will receive a periodic mailing tube from the Histocompatibility Laboratory in Seattle. This is for you to send in a blood serum sample to
						keep your status active on the list. Your dialysis nurse or lab tech can fill this for you. Please make sure that the sample is labeled with your name, the date drawn and sent back to the lab immediately.
						<br>
						<br>You need to get your annual flu vaccine every fall before and after transplant. If not done already, please complete 4 doses of the heptovax vaccine for hepatitis prevention.
						Also, please remember that smoking is a health risk and is absolutely prohibited.
						<br>
						<br>If you have internet access, you may find helpful information on the UNOS website at www.unos.org, and on the CTI website at www.transplanthealth.com.
						<br>
						<br>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age,
						that your outcome would be significantly better from a living donor.  If you would like us to forward information about our living donor program to you or someone you know please contact us.
						We can be reached at 206-598-6994 if you have any questions.
						<br>

						<br>Please do not hesitate to contact us with any questions or concerns at 206-598-6994.


						<%elseif Request.QueryString("Type")="Status7" then%>
						Your current transplant listing status has been changed to "Temporary Hold". The reason for the change is:

						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtInactive"))>0 then response.Write Replace(Request.Form("txtInactive"),vbCrLf,"<BR>")%>
						<%else%>
							<form action="LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Status7" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" ID="Hidden2">
							<br><br><textarea rows=6 cols=100 name="txtInactive" ID="Textarea2"></textarea>
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit2"></form>
						<%end If%>
						<br>
						<br>Your name is still on the transplant wait list but you will not be called for organ offers. You will continue
						to accrue wait time while you are on hold.
						<br>
						<br>Please do not hesitate to contact your transplant coordinator at 206-598-6994 with any questions or concerns.


						<%Elseif Request.QueryString("Type")="Relist" then%>

						<br><b>This is to confirm that as of <%=objRS("StartDate")%>, you have been reactivated on the waiting list for a <%=objRS("Organ")%> transplant at the University of Washington Medical Center.</b>

						<br>
						<br><b>When a donor <%=objRS("Organ")%> becomes available, it is imperative to be able to reach you at any given moment.</b>
						We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you have a cell phone, always keep it with you and make sure it is charged at all times.
						Also, if you ever need to travel, contact me in advance so that we have additional contact numbers or we know not to call you during that time.
						<br>
						<br>It is unknown how long the wait for an organ can be. This waiting period is generally regarded as the most stressful time during the transplant process. Maintaining your physical and emotional health is extremely important to us and we encourage you to live and travel
						normally during this time. Please refer to your transplant guidebook for tips to help you during the wait.
						<br />
						<br>Please notify me if you change your insurance, move, change your mailing address, phone numbers, change your dialysis center or schedule, become ill
						or require hospitalization, receive a blood transfusion, <%If objRS("Gender")="F" then Response.write "become pregnant, "%>. You may reach me at <%=objRS2("Phone")%>.
						You can leave a message on my voice mail of your changes. Or my fax number is <%=objRS2("Fax")%>. Also, please feel free to call any of the transplant team members any time
						if you have a question.
						<br>
						<br>While on the list, you will receive a periodic mailing tube from the Histocompatibility Laboratory in Seattle. This is for you to send in a blood serum sample to
						keep your status active on the list. Your dialysis nurse or lab tech can fill this for you. Please make sure that the sample is labeled with your name, the date drawn and sent back to the lab immediately.
						<br>
						<br>You need to get your annual flu vaccine every fall before and after transplant. If not done already, please complete 4 doses of the heptovax vaccine for hepatitis prevention.
						Also, please remember that smoking is a health risk and is absolutely prohibited.
						<br>
						<br>If you have internet access, you may find helpful information on the UNOS website at www.unos.org, and on the CTI website at www.transplanthealth.com.
						<br>
						<br>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age,
						that your outcome would be significantly better from a living donor.  If you would like us to forward information about our living donor program to you or someone you know please contact us.
						We can be reached at 206-598-6994 if you have any questions.

						<br><br>Please do not hesitate to contact us with any questions or concerns regarding any of these services at 206-598-6700.


						<%End IF%>
						<br>

						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>, <%=objRS2("Prefixe")%>
						<br><%=objRS2("Title")%>
						<br>UW Medicine Transplant Services
						<br>Phone: <%=objRS2("Phone")%> Fax: <%=objRS2("Fax")%>

						<br>
						<br>Although you are now listed for transplantation at the University of
						Washington Medical Center you also have the option to be listed  at other
						centers.  Listing at other centers in the Seattle or Spokane area will not
						change your waiting time as all of these programs have patients on the same
						list.  Listing however at programs in other regions of the country however may
						change your waiting time.  You may check the UNOS website at www.unos.org to
						determine the waiting times for different regions of the country.  Listing at
						other programs in other areas of the country may require that you be able to go
						to the programs in that area for evaluation.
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
implantation.
                        <br><br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to
patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>

						<br />CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br />
						<br /><%=objRS2("Center")%>
						<br /><%=objRS2("DialysisAddress")%>
						<br /><%=objRS2("DialysisCity")&" "&objRS2("DialysisState")&"  "&objRS2("DialysisZip")%>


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

				<%end If%>

				<%if Request.QueryString("Type")<>"Delist" then%>
				<br><p style="page-break-before: always">


				<table>
					<tr><td width="75%"><font size=+4>UNOS </font><font size=-2><i> Since 1984 -- sharing organs, sharing data, sharing life.</i></font>
								<br><font size=-4>UNITED NETWORK FOR ORGAN SHARING</font></td>
						<td width="25%"><font size=-2>700 North 4th Street, Richmond, VA 23218
							<br>P.O. Box 2484, Richmond, VA 23218
							<br>tel:804-782-4800
							<br>fax:804-782-4817
							<br><b>www.unos.org</b>
							</font></td>
					</tr></table>

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:15pt'>OPTN/UNOS: Your Resource for Organ Transplant Information<o:p></o:p></span></p>


<p><span style='font-size:9pt'>If you have a question regarding your own medical care, you always should call
your transplant center first. However, for general organ transplant-related information, you can call the United Network for Organ Sharing (UNOS) toll-free
patient services line at <b>1-888-894-6361</b>. <o:p></o:p></span>




<p ><span style='font-size:9pt'>Anyone, including potential transplant candidates, recipients, family members/friends, living donors, and/or donor family
members can call this number to:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal :-.5in;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>talk about organ donation, living donation, how the transplant and donation work,
     the donation process, transplant policies, and transplant/donor information; <o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>get a free patient
     information kit with helpful booklets, waiting list and transplant information,
     and a list of all transplant centers;<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>ask questions about
     the Organ Procurement and Transplantation Network (OPTN) web site (<u>www.optn.transplant.hrsa.org</u>); the UNOS Web site (<u>www.unos.org</u>);
     or the UNOS web site for living donors and transplant recipients (<u>www.transplantliving.org</u>);<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>learn how UNOS and the OPTN can help you;<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>talk about any concerns that you may have with a transplant center and how they perform</b><o:p></o:p></span></li>
</ul>
<p ><span style='font-size:9pt'>UNOS is a not-for-profit organization that provides all of the
administrative services for the national OPTN under federal contract to the Health Resources and Services Administration (HRSA), an agency under the U.S. Department of Health and Human Services (HHS). <o:p></o:p></span></p>

<p><span style='font-size:9pt'>UNOS and OPTN responsibilities include:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>writing educational
     material for patients, the public and professionals;<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>helping to make people aware of the need for donated organs and tissue;<o:p></o:p></span></li>
  <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>writing organ
     transplant policy with help from doctors, nurses, and the public;<o:p></o:p></span></li>

 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>coordinating the organ
     matching and placement process; <o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>collecting information about
     every organ transplant and donation that occurs in the United States. <o:p></o:p></span></li>


</ul>



<p ><span style='font-size:9pt'><b>Remember, you should contact your transplant center directly if you have questions or concerns about your own medical
care including medical records, work-up progress and test reports.</b> UNOS is not your transplant center, and staff at UNOS <u>will not</u> be able to transfer you to your transplant center, so
keep your transplant center's phone number handy. But, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our
toll-free patient services line at <b>1-888-894-6361</b>.<o:p></o:p></span></p>

<br />
<br />
<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:8pt'>UNOS PIL Final Rev 10-27-2010.1<o:p></o:p></span></p>


				<%End If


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
