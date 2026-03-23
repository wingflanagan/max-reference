<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="10" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim objParm1
					Dim objRS1
					Dim objCmd1
					Dim strSQL1
					Dim objParm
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
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
						<br>
						<br>
						<%=Date%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then%>
						<br>This is to confirm that as of today, <%=Date%>, your name has been placed on the waiting list for a liver transplant at the University of Washington Medical Center. 
						<%=Replace(Request.Form("txtMELDScore"),vbCrLf,"<BR>")%>
						<br>
						<br><b>When a donor liver becomes available, it is imperative to be able to reach you at any given moment.</b>
						We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night.
						If you have a cell phone, always keep it with you and make sure it is charged at all times. Also, if you ever need to travel, contact me in advance so that we know not to call you during that time.
						<br>
						<br>Please remember that this waiting period is generally regarded as the most stressful time during the whole transplant process. Maintaining your physical and emotional health is extremely
						important to us. Communicate any changes in your medical condition to us as soon as possible. If you are evaluated in an emergency room or hospitalized for any reason, please
						remind your doctor to send records of your evaluation to the transplant center, as it may affect your status on the list.
						<br>
						<br>To make the wait easier, support and counseling is available from your social worker Kathleen Martin. Also, a transplant support group meets bimonthly and is open to liver transplant candidates, post
						liver transplant patients, their family, and other support persons. Please do not hesitate to contact your social worker regarding any of those services at 206-598-6700.
						<br>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC 1-800-826-1121. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time.You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 800-826-1121.
						<br>
						<br>In compliance with UNOS Bylaws, the University of Washington Medical
  Center Liver Care Line has established on-call coverage plan which provides coverage for the liver transplant
programs, including transplant surgeon and transplant physician support and
availability for 365 a year, 24 hours a day, and 7 days a week. This 24
hour/7 day a week schedule provides for a transplant surgeon and a transplant
physician to be on the premises within one hour ground transportation time to
address urgent patient issues and facilitate organ acceptance, procurement, and
implantation. <br>
						<br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>Please do not hesitate to contact us with any questions or concerns at <%=objRS("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Liver Transplant Selection Committee
						<br>University of Washington Medical Center
						<br> Liver Transplant Services
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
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
					<%Else%>
						<br>You have been approved on <%=objRS("Committee")%> for <%=objRS("Organ")%> transplant at the University of Washington Medical Center and your name has been placed
						on the active UNOS waiting list. You meet the criteria for <%=objRS("Organ")%> transplant as determined by review of your heart, blood vessels, infection history, cancer evaluation,
						blood work, and physical examination performed at the University of Washington Medical Center.
						<br>
						<br>It is unknown how long the wait for an organ can be. This waiting period is generally regarded as the most stressful time during the transplant process. Maintaining your physical and emotional health is extremely important to us and we encourage you to live and travel
						normally during this time. Please refer to your transplant guidebook for tips to help you during the wait.
						<br>
						<br><b>When a donor <%=objRS("Organ")%> becomes available, it is imperative to be able to reach you at any given moment.</b>
						We will always try your home phone number as the first place to contact you for a transplant. Please make sure that you always answer your phone, especially in the middle of the night. If you have a cell phone, always keep it with you and make sure it is charged at all times.
						Also, if you ever need to travel, contact me in advance so that we have additional contact numbers or we know not to call you during that time.
						<br>
						<br>Please notify me if you change your insurance, move, change your mailing address, phone numbers, change your dialysis center or schedule, become ill
						or require hospitalization, receive a blood transfusion, <%If objRS("Gender")="F" then Response.write "become pregnant, "%>. You may reach me at <%=objRS("Phone")%>.
						You can leave a message on my voice mail of your changes. Or my fax number is <%=objRS("Fax")%>. Also, please feel free to call any of the transplant team members any time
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
						<br>In compliance with UNOS Bylaws, the University of Washington Medical
  Center Kidney Care Line has established on-call coverage plan which provides coverage for the liver/kidney transplant
programs, including transplant surgeon and transplant physician support and
availability for 365 a year, 24 hours a day, and 7 days a week. This 24
hour/7 day a week schedule provides for a transplant surgeon and a transplant
physician to be on the premises within one hour ground transportation time to
address urgent patient issues and facilitate organ acceptance, procurement, and
implantation. 
						
						<br>
						<br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br><br>Please do not hesitate to contact us with any questions or concerns at 206-598-6994.
						<br />
						
						<br>Sincerely,
						<br>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td width="50%"><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%></td>
						<td width="50%">cc: <%=objRS("Center")%></td>
						</tr>
						<tr>
						<td><%=objRS("Title")%></td>
						<td><%=objRS("DialysisAddress")%></td>
						</tr>
						<tr>
						<td>UWMC Transplant Services</td>
						<td><%=objRS("DialysisCity")&" "&objRS("DialysisState")&"  "&objRS("DialysisZip")%></td>
						</tr>
						<tr>
						<tr></tr>
						<tr></tr>
						<td>Phone: <%=objRS("Phone")%> Fax: <%=objRS("Fax")%></td>
						<td></td>
						</tr>
						
						</table>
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
								
								<br>cc:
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

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:15pt'>The UNOS Toll-free Patient Services Line:<br /> Your Resource for Organ Transplant Information<o:p></o:p></span></p>


<p><span style='font-size:9pt'>If you have a question regarding your own medical care, you always should call
your transplant hospital first. However, for general organ transplant-related information, you should call the United Network for Organ Sharing (UNOS) toll-free 
patient services line at <b>1-888-894-6361</b>. <br />Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family 
members, can call this number to:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal :-.5in;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Get a free patient
     information kit with helpful booklets, waiting list and transplant information,
     and a list of all transplant hospitals.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Ask questions about
     the Organ Procurement and Transplantation Network (OPTN) web site (<u>www.optn.transplant.hrsa.org/</u>); the UNOS Web site (<u>www.unos.org/</u>); 
     or the UNOS web site for living donors and transplant recipients (<u>www.transplantliving.org/</u>).<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Learn how UNOS and the OPTN can help you.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Talk about any concerns that you may have with a transplant hospital.</b><o:p></o:p></span></li>
</ul>
<p ><span style='font-size:9pt'>UNOS is a not-for-profit organization that provides the 
administrative services for the national OPTN under federal contract to the Health Resources and Services Administration (HRSA), an agency under the U.S. Department of Health and Human Services (HHS). <o:p></o:p></span></p>

<p><span style='font-size:9pt'>UNOS and the OPTN are responsible for:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Providing educational
     material for patients, the public, and professionals.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Raising awareness of the need for donated organs and tissue.<o:p></o:p></span></li>
  <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Writing organ
     transplant policy with help from transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public.<o:p></o:p></span></li>
        
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Coordinating organ procurement, 
     matching and placement. <o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Collecting information about
     every organ transplant and donation that occurs in the United States. <o:p></o:p></span></li>

 
</ul>



<p ><span style='font-size:9pt'><b><i>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical
care including medical records, work-up progress, and test results.</b></i>
<br /><br /> UNOS is <i>not</i> your transplant hospital, and staff at UNOS <u>will not</u> be able to transfer you to your transplant hospital, so
keep your transplant hospital's phone number handy. 
<br /><br />However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our 
toll-free patient services line at <b>1-888-894-6361</b>.<o:p></o:p></span></p>

<br />
<br />
<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:8pt'>UNOS PIL Final Rev 1-21-2014<o:p></o:p></span></p>
							
							
						<%End If%>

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
