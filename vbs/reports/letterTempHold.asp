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
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd1
					Dim objParm1
					Dim objRS1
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
					
						<br>Your current transplant listing status has been changed to "Temporary Hold". The reason for the change is:
						<br>
						<br>1. <%=Request.Form("txtReason1")%>
						<%If Len(Request.Form("txtReason2"))>0 then Response.write("<br> 2. "&Request.Form("txtReason2")) %>
						<%If Len(Request.Form("txtReason3"))>0 then Response.write("<br> 3. "&Request.Form("txtReason3")) %>
						<%If Len(Request.Form("txtReason4"))>0 then Response.write("<br> 4. "&Request.Form("txtReason4")) %>
						<br>
						<br>Your name is still on the transplant wait list but you will not be called for organ offers. You will continue
						to accrue wait time while you are on hold.
						<br>
						<br>Please contact <%=Request.Form("txtPhoneContact")%> when you would like to be reconsidered for ACTIVE status.
						<br>
						<br>You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time.You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact your transplant coordinator at <%=objRS("Phone")%>.
						<br>
						<br>In compliance with UNOS Bylaws, the University of Washington Medical
  Center Kidney Care Line has established on-call coverage plan which provides coverage for the kidney transplant
programs, including transplant surgeon and transplant physician support and
availability for 365 a year, 24 hours a day, and 7 days a week. This 24
hour/7 day a week schedule provides for a transplant surgeon and a transplant
physician to be on the premises within one hour ground transportation time to
address urgent patient issues and facilitate organ acceptance, procurement, and
implantation. <br>
						
						<br>
					
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>
						<br>Transplant Team
						<br>UWMC Transplant Services
						<br>
					    <br>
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
							<br>
						<br><%=objRS("Center")%>
						<br><%=objRS("DialysisAddress")%>
						<br><%If Len(objRS("DialysisState"))>0 then response.Write objRS("DialysisCity")&", "&objRS("DialysisState")&"  "&objRS("DialysisZip")%>
						<br>
						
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

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>Dear
Patient,<o:p></o:p></span></p>


<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>Because
you are interested in organ transplantation, we want you to be aware of
important resources and services provided by the national transplant network.
We also encourage you to learn more about transplant data and policies and to
take part in the policy development process. <o:p></o:p></span></p>


<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>United
Network for Organ Sharing (UNOS) is a not-for-profit organization that
administers the national Organ Procurement and Transplant Network (OPTN). This
is made possible through a contract with the Health Resources and Services
Administration (HRSA) of the U.S. Department of Health and Human Services
(HHS). <o:p></o:p></span></p>

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>The
OPTN and UNOS help the transplant community and patients like you by:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>coordinating the organ
     matching and placement process; <o:p></o:p></span></li>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>collecting data about
     every transplant that occurs in the </span><st1:country-region><st1:place><span
       style='font-size:9pt'>United States</span></st1:place></st1:country-region><span
     style='font-size:9pt'>; <o:p></o:p></span></li>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>developing organ
     transplant policy with input from medical staff, transplant patients,
     donor families, and living donors;<o:p></o:p></span></li>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>creating educational
     material for professionals, patients, and the public; and <o:p></o:p></span></li>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>increasing public
     awareness of the need for donated organs and tissues.<o:p></o:p></span></li>
</ul>


<p class=MsoNormal style='margin-right:-.5in'><b style='mso-bidi-font-weight:
normal'><u><span style='font-size:9pt'>UNOS Patient Services<o:p></o:p></span></u></b></p>

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>An
important service is the UNOS toll-free Patient Services line: 1-888-894-6361<b
style='mso-bidi-font-weight:normal'> (Please do not call this UNOS number to
reach your transplant center)</b>. Transplant patients, family members/friends,
living donors, donor family members, and the public can call this number to:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>discuss general
     information about organ donation, living donation, the transplant process,
     transplant policies, and transplant data; <o:p></o:p></span></li>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>receive a free patient
     information kit with helpful booklets, waiting list and transplant data,
     and a list of all transplant centers;<o:p></o:p></span></li>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>ask questions about
     information on the UNOS Web site for transplant patients and living
     donors: www.transplantliving.org; and <o:p></o:p></span></li>
 <li class=MsoNormal style='margin-right:-.5in;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>discuss problems you
     may have with a transplant center related to a possible policy violation. 
<b>(Call your center directly to discuss
questions or concerns about your personal medical care.)</b><o:p></o:p></span></li>
</ul>


<p class=MsoNormal style='margin-right:-.5in'><b style='mso-bidi-font-weight:
normal'><u><span style='font-size:9pt'>Data access<o:p></o:p></span></u></b></p>

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>Understanding
transplant data can help you make informed decisions about your transplant
care. The Federal government makes sure that important data about all
transplant programs in the </span><st1:country-region><st1:place><span
  style='font-size:9pt'>U.S.</span></st1:place></st1:country-region><span
style='font-size:9pt'> are available to the public. You can access
transplant survival rate data at: www.ustransplant.org (choose "Program and OPO
Data"). You can view the size of waiting lists and the number of transplants
completed at each transplant center at http://optn.transplant.hrsa.gov (choose
"Data," then "View Data Reports").<o:p></o:p></span></p>


<p class=MsoNormal style='margin-right:-.5in'><b style='mso-bidi-font-weight:
normal'><u><span style='font-size:9pt'>Transplant Policies<o:p></o:p></span></u></b></p>

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>Patients
have a role in the transplant policy-making process. When OPTN/UNOS Committees
develop policy proposals, you can provide your opinion through the public
comment process. To comment on a proposal, visit the OPTN Web site at
http://optn.transplant.hrsa.gov (choose "Policy Management," then "Public
Comment"). <o:p></o:p></span></p>


<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>At
this Web site, you can sign up to be notified every time proposals are ready
for public comment. If you do not have internet access, UNOS will mail the
public comment information to you. Please send your request to: OPTN/UNOS
Public Comment Coordinator; United Network for Organ Sharing; </span><st1:Street><st1:address><span
  style='font-size:9pt'>700 N. 4th Street</span></st1:address></st1:Street><span
style='font-size:9pt'>; </span><st1:place><st1:City><span style='font-size:
  9pt'>Richmond</span></st1:City><span style='font-size:9pt'>, </span><st1:State><span
  style='font-size:9pt'>VA</span></st1:State><span style='font-size:9pt'>
 </span><st1:PostalCode><span style='font-size:9pt'>23218</span></st1:PostalCode></st1:place><span
style='font-size:9pt'>. <o:p></o:p></span></p>


<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:9pt'>UNOS
is happy to provide you with helpful information as you address your transplant
needs. If you have questions about the role of UNOS and the OPTN, the transplant
system, transplant data, or transplant policies, please contact the UNOS
Patient Services line at: 1-888-894-6361.<o:p></o:p></span></p>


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
