<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>


<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >

		<% 'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS5
					Dim objRSDate
					Dim objRS2
					Dim objRS3
					Dim objCmd
					Dim objCmd1
					Dim objParm
					Dim objParm1
					Dim objConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL2
					Dim strSQL3
					Dim strSQL4
					Dim adCmdText
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim blnCriticalError
					Dim oConn
					Dim blnFirstParameter
					Dim RecordPatientID
					Dim PatientIDFromVessel
					Dim objCmd3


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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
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
						<p>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then%>

					<%Else%>
						<p>
						We hope this letter finds you well! Thank you for choosing the University of Washington Medical Center, (UWMC) for your kidney transplantation needs. 
						This letter is a yearly review. We want to make sure you are in optimal health and that transplant is still a safe treatment choice for you. 
						Additionally, we want to ensure that we have the correct contact information for you when a potential donor is identified. Your current listing status is <%if  InStr(objRS("PatientStatus"),"Status 7") then response.write "on hold" else if InStr(objRS("PatientStatus"),"Active") then response.write "active"%>.
						<br />
						<br><b>Chart Review:</b>
						
					    <p>Review of your chart reveals that we need the following items updated to maintain your clearance for transplant and to maintain your current status on our transplant list:
						<ul>
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<!-- #include file="requiredKPItemsDisplay.inc" -->
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						
						<!-- #include file="routineKPItemsDisplay.inc" -->
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<!-- #include file="phase2KPItemsDisplay.inc" -->
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    </ul>
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" &Request.Form("txtRefID")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<p>The following are miscellaneous items needed to complete your evaluation:
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<p><b>Please complete these in the next 3 months to prevent a change on your listing status.</b>
						<br />
						<br />Have your physician's office fax the test results to us at 206-598-2201. 
						<br /><br />
						 <%if objRS("EmployLName")="Havens" then %>
						    If you prefer to have the testing completed at the UWMC, we would be happy to arrange for the testing. <b>Please call the Program Coordinator at 206-598-5180 to arrange the testing at UWMC</b>. 
						   <%else %>
						     If you prefer to have the testing completed at the UWMC, we would be happy to arrange for the testing. <b>Please call the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to arrange the testing at UWMC</b>.
						 <%end if%>
						
						
						<p><b>Demographic and Contact Updates:</b>
						<br />
						<br />Enclosed is a demographics sheet and update for your post transplant care plan. It is vital that we receive any changes to your contact information, as UNOS allows only one hour for the Transplant Center to contact you when you are identified as a candidate for transplant.
						<br />
						<br />Please verify your address, phone number, emergency contacts and insurance are up to date. And complete the Post Transplant Care Plan. Please return both of these in the envelope provided.
						<br />
						<br /><b>Histocompatibility Lab:</b>
						As a reminder, please make sure that when you receive that mailer from the Histocompatibility Lab in Seattle that you have your blood drawn and the sample mailed back to them immediately.
						<b>If you do not have a recent blood sample in the Histocompatibility Lab, you may be bypassed for a kidney offer.</b>
						<br />
						<br /><b>United Network of Organ Sharings:</b>
						<br />
						<br>Enclosed is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>UNOS regulations only allow us one hour to find patients when they come up as a candidate for deceased donor transplant. Furthermore
						if your PRA sample is not current in the HLA lab you may be bypassed for a <%=objRS("Organ")%> you would otherwise be eligible for.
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
						
						<br><b>Living Kidney Donation Option:</b>
						We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, your outcome would be significantly better from a living donor. If you would like us to share information about living donor program to you or someone you know please contact us. 
						<br />
						<br>Thank you for helping us with your transplant experience and for your understanding of the requests.
						<br />
						<br>If you have any questions, please contact your transplant coordinator:
						<%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%> at <%=objRS("Phone")%>
						
						<br />
						<br>Sincerely,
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
			
			<p style="page-break-before: always">

					<%'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					
					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from qSummary Where PatientID =" & Request.QueryString("ID")&" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, objConn,1 , 3
			
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString("ID") &" and (Relationship<>'Guarantor' or Relationship is Null) order by PriorityNumber"
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, objConn,1 , 3

					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qPhysicians Where PatientID =" & Request.QueryString("ID") &" "
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, objConn,1 , 3

					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL3 = "Select * from Insurance Where PatientID =" & Request.QueryString("ID") &" and Inactive=0 Order by OrderNum "
					'Open the recordset getting the patient details
					objRS3.Open strSQL3, objConn,1 , 3

					
					%>
				<p>Actively Listed Kidney - - Updated Information                     
				<br> Date: <%=Date%></p>
				<hr color="#191995">
				<Font color="#191995" size=2><b>DEMOGRAPHIC INFORMATION</b></font>
				
					<table border="0" cellpadding="0" cellspacing="0" width="100%" >
						<tr >
							<td >Name</td>
							<td colspan="3"><%=objRS("FirstName")&" "&objRS("MiddleName")&" "&objRS("LastName")%></td>
						</tr>
						<tr>
							<td >Address</td>
							<td colspan="3"><%=objRS("Address")%>, <%=objRS("City")&", "&objRS("State")&" "&objRS("Zip")%></td>
						</tr>
						<tr>
							<td width="15%">Home Phone</td>
							<td width="35%"><%=objRS("HomePhone")%></td>
							<td width="15%">Work Phone</td>
							<td width="35%"><%=objRS("WorkPhone")%></td>
						</tr>
						<tr>
							<td width="15%">Cell Phone</td>
							<td width="35%"><%=objRS("CellPhone")%></td>
							<td width="15%">Other Phone</td>
							<td width="35%"><%=objRS("AltPhone")%></td>
						</tr>
			</table>
		
			<hr color="#191995">
				<Font color="#191995" size=2><b>EMERGENCY CONTACTS</b></font>
				<br><i><b>Primary Contact</b></i>
				<%If not objRS1.EOF then%>
				<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr >
							<td >Name</td>
							<td colspan="3"><%=objRS1("FirstName")&" "&objRS1("LastName")%></td>
						</tr>
						<tr>
							<td >Relation to Patient</td>
							<td colspan="3"><%=objRS1("Relationship")%></td>
						</tr>
						<tr>
							<td width="15%">Home Phone</td>
							<td width="35%"><%=objRS1("HomePhone")%></td>
							<td width="15%">Work Phone</td>
							<td width="35%"><%=objRS1("WorkPhone")%></td>
						</tr>
						<tr>
							<td width="15%">Cell Phone</td>
							<td width="35%"><%=objRS1("OtherPhone")%></td>
							<td ></td>
							<td></td>
						</tr>
				</table>
				<%ELse%>
				<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr >
							<td >Name</td>
							<td colspan="3">______________________________________________</td>
						</tr>
						<tr>
							<td >Relation to Patient</td>
							<td colspan="3">_______________________________________________</td>
						</tr>
						<tr>
							<td width="15%">Home Phone</td>
							<td width="35%">_______________________</td>
							<td width="15%">Work Phone</td>
							<td width="35%">_______________________</td>
						</tr>
						<tr>
							<td width="15%">Cell Phone</td>
							<td width="35%">_______________________</td>
							<td ></td>
							<td ></td>
						</tr>
				</table>
				<%End If%>
				<br><i><b>Secondary Contact</b></i>
				<%if not objRS1.EOF then objRS1.MoveNext%>
				<%If not objRS1.EOF then%>
				<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr >
							<td >Name</td>
							<td colspan="3"><%=objRS1("FirstName")&" "&objRS1("LastName")%></td>
						</tr>
						<tr>
							<td >Relation to Patient</td>
							<td colspan="3"><%=objRS1("Relationship")%></td>
						</tr>
						<tr>
							<td width="15%">Home Phone</td>
							<td width="35%"><%=objRS1("HomePhone")%></td>
							<td width="15%">Work Phone</td>
							<td width="35%"><%=objRS1("WorkPhone")%></td>
						</tr>
						<tr>
							<td width="15%">Cell Phone</td>
							<td width="35%"><%=objRS1("OtherPhone")%></td>
							<td ></td>
							<td></td>
						</tr>
				</table>
				<%ELse%>
				<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr >
							<td >Name</td>
							<td colspan="3">______________________________________________</td>
						</tr>
						<tr>
							<td >Relation to Patient</td>
							<td colspan="3">_______________________________________________</td>
						</tr>
						<tr>
							<td width="15%">Home Phone</td>
							<td width="35%">_______________________</td>
							<td width="15%">Work Phone</td>
							<td width="35%">_______________________</td>
						</tr>
						<tr>
							<td width="15%">Cell Phone</td>
							<td width="35%">_______________________</td>
							<td ></td>
							<td ></td>
						</tr>
				</table>
				<%End If%>
					<hr color="#191995">
					<Font color="#191995" size=2><b>PHYSICIAN INFORMATION</b></font>
						<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr >
							<td >Nephrologist</td>
							<td colspan="3"><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")%></td>
						</tr>
						
						<tr>
							<td width="15%">Dialysis Center</td>
							<td width="40%"><%=objRS("Center")%></td>
							<td width="20%">Dialysis Schedule</td>
							<td width="25%"><%=objRS("DialysisSchedule")%></td>
						</tr>
						<tr>
							<td width="15%"><input type=checkbox  <%if objRS("DialysisType")="Hemodialysis" then Response.Write "CHECKED"%> > Hemo</td>
							<td width="40%"><input type=checkbox  <%if objRS("DialysisType")="Peritoneal Dialysis" then Response.Write "CHECKED"%> > Peritoneal</td>
							<td width="20%"></td>
							<td width="25%"></td>
						</tr>
						
					</table>
					
						
				<hr color="#191995">
				<Font color="#191995" size=2><b>MEDICAL INSURANCE</b></font>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td></td>
						<td colspan="3" align="right"><i>If your insurance coverage changes at any time, please notify the UWMC Transplant Department immediately at 206-598-4819.</i></td>
						</tr>
						<tr>
							<td colspan="2"><i><b>Primary Medical Insurance</b></i></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td >Insurance Company</td>
							<td colspan="3"><%if not objRS3.EOF then Response.Write objRS3("Type")&": "&objRS3("GroupName") %></td>
						</tr>
						<tr>
							<td >Subscriber Name/Relation</td>
							<td colspan="3"><%if not objRS3.EOF then Response.Write objRS3("SubName")&" / "&objRS3("Relationship")%></td>
						</tr>
						<tr>
							<td width="25%">Subscriber SSN</td>
							<td width="30%"><%if not objRS3.EOF then Response.Write objRS3("SubSSN")%></td>
							<td width="15%">ID #</td>
							<td width="30%"><%if not objRS3.EOF then Response.Write objRS3("PolicyID")%></td>
						</tr>
						<tr>
							<td >Group Name</td>
							<td ><%if not objRS3.EOF then Response.Write objRS3("NetworkName")%></td>
							<td >Group #</td>
							<td ><%if not objRS3.EOF then Response.Write objRS3("GroupID")%></td>
						</tr>
						<%if not objRS3.EOF then objRS3.MoveNext%>
						<tr><td colspan="4"><br></td></tr>
						<tr>
							<td colspan="2"><i><b>Secondary Medical Insurance</b></i></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td >Insurance Company</td>
							<td colspan="3"><%if not objRS3.EOF then Response.Write objRS3("Type")&": "&objRS3("GroupName") %></td>
						</tr>
						<tr>
							<td >Subscriber Name/Relation</td>
							<td colspan="3"><%if not objRS3.EOF then Response.Write objRS3("SubName")&" / "&objRS3("Relationship")%></td>
						</tr>
						<tr>
							<td width="25%">Subscriber SSN</td>
							<td width="30%"><%if not objRS3.EOF then Response.Write objRS3("SubSSN")%></td>
							<td width="15%">ID #</td>
							<td width="30%"><%if not objRS3.EOF then Response.Write objRS3("PolicyID")%></td>
						</tr>
						<tr>
							<td >Group Name</td>
							<td ><%if not objRS3.EOF then Response.Write objRS3("NetworkName")%></td>
							<td >Group #</td>
							<td ><%if not objRS3.EOF then Response.Write objRS3("GroupID")%></td>
						</tr>
					</table>
					
			<hr color="#191995">
				<Font color="#191995" size=2><b>HEALTH UPDATE</b></font>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td width="10%">Weight</td>
							<td width="20%">_______________</td>
							<td width="35%">Are you currently smoking?</td>
							<td width="35%"><input type=checkbox > Yes
											<input type=checkbox > No</td>
							
						</tr>
						<tr><td colspan="4">List all Medical Events (including hospitalizations, cardiac, transfusions, surgical procedures, etc.):</td></tr>
						<tr><td colspan="4"><br></td></tr>
						<tr >
							<td colspan="4">___________________________________________________</td>
						
						</tr>
						
					</table>
					
					<p style="page-break-before: always">
					
					
					Name: <%=objRS("FirstName")&" "& objRS("LastName")%>____U#: <%=objRS("HospitalNum")%>_______________
					Date: <%=FormatDateTime(Date,0)%>
					<br />
					<br />
					<br />		
					<center><font size=+2>It's Time to Update Your Post-Transplant Care Plan</font></center>
					<br />
					<br />
					
					<font size=+1>You filled out a "care plan" when you were first listed for transplant. You listed who would be available to take care of you, provide meals and other chore services, provide transportation to and from medical follow-up appointments, and provide a general non-professional level of medical care. By now
					you have been on the waiting list for over a year and we want to know of any changes to your plan.
					<br />
					<br />
					<font size=+1><b>Who will be the caregivers to provide support and assistance to you after your transplant?</b>
					<br />
					<br />
					<br />
					<br />
					<br />
					<b>If you do not live in the Puget Sound area, where will you stay locally after your transplant? Which of your caregivers listed above will stay with you?</b>
					<br />
					<br />
					<br />
					<br />
					<br />
					<b>How will you get to all your many outpatient follow-up appointments after the transplant? </b>
					<br />Remember, you won't be able to drive yourself for six weeks after surgery.
					<br />
					<br />
					<br />
					<br />
					<br />
					<b>Are there any other changes to your living situation or care plan that we need to be aware of?</b>
					<br />
					<br />
					<br />
					<br />
					<br />
					Always keep us updated of any changes to your address or contact phone numbers, health, financial and insurance status, and caregiver support network. We're here to help make your transplant experience as smooth as possible, but we need your help too!
					<br />
					<br />
					<font size = -1>
					<br />Jeff Harder, MSW, LICSW
					<br />Transplant Social Worker
					<br />1959 NE Pacific St., mailstop 356125
					<br />Seattle, WA 98195
					<br />206-598-4676 - voice
					<br />206-598-6333 - fax
					<%
					
			'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
								
					objConn.Close
					Set objConn = Nothing

	%>
	
	
	
	
	
	
	
	

	</body>

</html>
