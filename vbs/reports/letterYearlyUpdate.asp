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
					Dim objRS3
					Dim objCmd3
					Dim objRS2
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim objParm1
					Dim objCmd1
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

					If not objRS.EOF then
					
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1" , oConn, 1, 3%>
						
					
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				<%If objRS("Organ")="Liver" then%>

					<%Else%>
						<br>We are writing regarding your evaluation with our program for <%=objRS("Organ")%> Transplant. I hope this letter finds you well and you continue to be excited about transplant!
						<br>
						<br />We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%> with any questions or concerns at <%=objRS("Phone")%>.
						<br />
						<%if  objRS("PatientStatus")="Status 7" then%>
						<br>Your status on the transplant list is on hold. However, review of your chart reveals that
						we will need the following items updated to maintain your clearance for transplant.
						<%Else%>
						<br>Review of your chart reveals that we will need the following items updated to maintain your clearance 
						for transplant and to remain active on our transplant list.
						<%end If%>
						<br>
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<p>The following is required prior to starting the rest of your work up testing:
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						<p></b>Your nurse coordinator will review the results and will contact you to ask you to move on to the next step of your work up testing.
						<br />
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						</b><p></b>The following are miscellaneous items needed to complete your evaluation:
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<p></b>
						<%if objRS("EmployLName")="Alm" then %>
						Our medical team at University of Washington Kidney/Pancreas Transplant Program would like to remind you that the following transplant requirements mentioned below are <b>due to be updated to maintain transplant listing at our center</b>. Please call the Program Coordinator, Kristina Ranum <b>at 206-598-5180 to arrange the testing at UWMC</b>. As you are a Kaiser Permanente Washington patient, your transplant test /studies will be scheduled at Kaiser Permanente Washington (KPW). <b>Please contact KPW Transplant Nurse Coordinator, Julie Huff at 206-326-2102.</b>
						<p><%end if %>
						
						
						 <%if objRS("EmployLName")="Havens" then %>
						    If you prefer to have the testing completed at the UWMC, we would be happy to arrange for the testing. <b>Please call the Program Coordinator, Kristina Ranum at 206-598-5180 to arrange the testing at UWMC</b>. 
						    <%else %>
						     If you prefer to have the testing completed at the UWMC, we would be happy to arrange for the testing. <b>Please call the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %>  to arrange the testing at UWMC</b>.
						    <%end if%>
						<br />Please have your physician's office fax the test results to us at 206-598-2201. 
						<br />
						<br />We apologize for the interruption but we need to make sure the transplant process is as safe as we can make it for you
						and these test results will assist us with that mission.
						<br>
						<br>Lastly, we would greatly appreciate you to tell us when your contact numbers and other information changes. 
						As you know, <b>UNOS regulations only allow us one hour to find patients when they come up as a candidate for deceased donor transplant. Furthermore
						if your PRA sample is not current in the HLA lab you may be bypassed for a <%=objRS("Organ")%> you would otherwise be eligible for.</b>
						<br>
						
						<br>
						If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC <%=objRS("Phone")%>. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. Listing at other centers in the Seattle or Spokane area will not change your waiting time as all 
						of these programs have patients on the same list. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						You may check the UNOS website at <u>http://unos.org</u> to determine the waiting times for different regions of the country.
						If you would like additional information on these options, please contact your transplant coordinator, <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>.
						
						<br />
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>Thank you for helping us with your transplant experience and for your understanding of the requests.
						<br>
						<br>Sincerely,
						<br>
						<br>
											
						<br>
						<br>Transplant Team
						<br>UWMC Transplant Services
						
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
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
							
						Set objRS2 =  Server.CreateObject("ADODB.Recordset")
						  objRS2.Open "Select * from qDialysis where (ReferralID =" &Request.Form("txtRefID")&") ", Oconn, 1, 3
							If not objRS2.EOF then%>		
							<br><br><%=objRS2("Center")%>
							<br><%=objRS2("Address")%>
							<br><%If Len(objRS2("State"))>0 then response.Write objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%>
							<%End If
							
							objRS2.Close
							Set objRS2 = Nothing%>

						<br><p style="page-break-before: always">
	<p><font size=+3><b>OPTN </font>
<br><font size=+2><center>The Organ Procurement and Transplantation Network
<br>Toll-free patient services line:
<br>Your resource for organ transplant information</center></b></font>
<br>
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
<br><br />
Updated 4/1/2019
					
				<%End IF
				'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing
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
