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
					Dim objCmd3
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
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
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<p>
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

					<%Else%>
						<br>Your name was added to the National Kidney Registry. The main objective of the National Kidney Registry is to coordinate live donor/recipient exchanges.  However, they sometimes have a situation where one of the donors cannot donate to a person on their list but this person would still like to donate.  The NKR now has a program where the centers that participate can list their patients with blood groups A, B and AB with a panel reactive antibody titer at or over 80% to be considered for a living kidney donor transplant from one of these donors who has not yet been able to find a match.  
                         <br />
                         <br />Participation in this program is purely voluntary and will not affect your status at UWMC.  More information on the National Kidney Registry can be found at: <u>www.kidneyregistry.org</u>.
						<br>
						<br><b>You remain active on the UNOS deceased donor waiting list through the UWMC.  Your responsibilities on that waiting list remain the same.  If at any time you have any additional questions regarding your wait list status please contact me at <%=objRS("Phone")%></b>.
						<br>
						<br>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, and your current age, that your outcome would be significantly better from a living donor. If you would like us to forward information about our living donor program to you or someone you know please contact us. We can be reached at 206-598-3627 if you have any questions.
						<br>
						<br>Although you are now listed for transplantation at the University of Washington Medical Center you also have the option to be listed  at other centers.  Listing at other centers in the Seattle or Spokane area will not change your waiting time as all of these programs have patients on the same list.  Listing however at programs in other regions of the country however may change your waiting time.  You may check the UNOS website at http://unos.org to determine the waiting times for different regions of the country.  Listing at other programs in other areas of the country may require that you be able to go to the programs in that area for evaluation.
						<br>
						<br />In compliance with UNOS Bylaws, the University of Washington Medical Center Kidney Care Line has established on-call coverage plan which provides coverage for the liver/kidney transplant programs, including transplant surgeon and transplant physician support and availability for 365 a year, 24 hours a day, and 7 days a week. This 24 hour/7 day a week schedule provides for a transplant surgeon and a transplant physician to be on the premises within one hour ground transportation time to address urgent patient issues and facilitate organ acceptance, procurement, and implantation.
						<br />
						<br>Attached is the "Patient Information Letter" from the United Network for Organ Sharing (UNOS). It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
						<br />
						<br />Please do not hesitate to contact us with any questions or concerns at <%=objRS("Phone")%>.

						<br>
					<%End If%>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br>Clinical Transplant Nurse Coordinator
						<br>Kidney Care
						<br>
						<br>cc: <%=objRS("Center")%>
						<br><%=objRS("DialysisAddress")%>
						<br><%=objRS("DialysisCity")&", "&objRS("DialysisState")&"  "&objRS("DialysisZip")%>
						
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
							Set objCmd1 = Nothing%>	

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


					<%End If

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
