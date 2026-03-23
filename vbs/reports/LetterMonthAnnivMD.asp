<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objRSPCC
					Dim objCmd
					Dim objCmd1
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
					objRSPCC.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
                    

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
<%

	Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.qAnnivMD"
		strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" and PhysicianID='"&Request.Form("txtMDID")&"'  "
	
	objRS.Open strOpen , Oconn, 1, 3
								
	
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select * from TestScheduling Where PatientID="&Request.QueryString("ID")&" and TestName='Tx Clinic Visit' Order by DateScheduled desc", Oconn, 1, 3
	%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						
						<br><%=objRS("FName")&" "& objRS("LName")%>, <%if Len(objRS("MDPrefixe"))>0 then response.Write objRS("MDPrefixe") else response.Write "MD"%>
						<%if len(objRS("Address1"))>0 then response.Write "<br>"&objRS("Address1")%>
						<%if len(objRS("Address2"))>0 then response.Write "<br>"&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")%>
						<br>
						<br>Dear <%=objRS("FName")&" "& objRS("LName")%>, <%if Len(objRS("MDPrefixe"))>0 then response.Write objRS("MDPrefixe") else response.Write "MD"%>
						<br>
						<br>Our mutual patient, <b><%=objRS("FirstName")&" "& objRS("LastName")&", DOB: "&objRS("DOB")%></b> is due for annual post-liver transplant follow-up.
						
						<%If Request.Form("Action") = "Update" Then%>
						<%If Len(Request.Form("txtAppointBox"))>0 then response.Write""&Replace(Request.Form("txtAppointBox"),vbCrLf,"<BR>")%>
						<%else%>
						<form action="LetterMonthAnnivMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" >
							<%if Request.Form("txtSpokane")=1 then %>
							<input type="hidden" name="txtSpokane" value=<%=Request.Form("txtSpokane")%> >
							<%end if %>
							<input type="hidden" name="txtMDID" value=<%=Request.Form("txtMDID")%> >
							<textarea rows=2 cols=80 name="txtAppointBox">
						<%If objRS("Gender")="M" then Response.write "He "%><%if objRS("Gender")="F" then Response.Write "She "%>is scheduled for the <%if Request.Form("txtSpokane")=1 then  response.write "UW Medicine Liver Transplant Clinic - Spokane " else response.write "UWMC Transplant Services Clinic "%>on <%if not objRS1.EOF then response.Write objRS1("DateScheduled")%>.
						</textarea>	
						<%end If%>
						<br>We are requesting that the following annual evaluation be completed through your office, with the reports forwarded to UWMC Transplantation Services.
						<br>
						<br>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtBox"))>0 then response.Write""&Replace(Request.Form("txtBox"),vbCrLf,"<BR>")%>	
						<%else%>
							
							<textarea rows=23 cols=80 name="txtBox" wrap="soft">&nbsp;&nbsp;&#149; Chest x-ray (PA/lateral)
&nbsp;&nbsp;&#149; Abdominal CT Scan (HCC surveillance)
&nbsp;&nbsp;&#149; Abdominal ultrasound with doppler (special attention to vascular flows)
&nbsp;&nbsp;&#149; Liver biopsy
&nbsp;&nbsp;&#149; The following lab work:
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Basic Metabolic Panel (NA, K, CL, CO2, GLU, BUN, CREAT, CA)
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Hepatic Function Panel (ALB, TP, TBILI, DBILI, ALK, AST, ALT)
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Hepatitis B PCR DNA, Hepatitis C RNA Quant.
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; CBC with platelet count; CBC with Differential
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Magnesium
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; PT
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; PO4
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; GGT
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Lipid Panel (Total CHOL, TRIG, HDL, LDL)
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; 24-hour urine collection for creatinine clearance & total protein (instructions enclosed)
	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Tacrolimus (FK-506); Cyclosporine, or Rapamune, as appropriate
	
							</textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145. 
						<br>Please fax reports to the Liver Transplant Coordinators Office:
						
						<br>Fax: <%=objRS("Fax")%>
						
						<br>Address: Transplant Services, 1959 NE Pacific Street, Box 356175, Seattle, WA 98195-6175
						<br />
						
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. Thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName") %>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						
						<br><p style="page-break-before: always">
						
						
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("PtAddress")%>
						<br><%=objRS("PtCity")&", "&objRS("PtState")&"  "&objRS("PtZip")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%><%=objRS("LastName")%>
						<br>
						<br>This Letter is to confirm your appointment at the <%if Request.Form("txtSpokane")=1 then response.write "UW Medicine Liver Clinic in Spokane" else response.write "University of Washington Medical Center"%>, for post-liver transplant annual follow-up.
						 <br>
						 <br>Enclosed is a copy of the letter to your local physician detailing the work-up you will need to complete for your post-liver transplant follow-up. 
						<br />
						 
						<br>All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity verification purposes.
						 
						<br>
						<br><u><b><%=FormatDateTime(objRS1("DateScheduled"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(Right(objRS1("TimeScheduled"),11),5)&Right(Right(objRS1("TimeScheduled"),11),2)%> - Transplant Services Clinic Appointment</b>
						<ul>
						<li>You will meet with the Liver Team. <%if Request.Form("txtSpokane")=1 then response.write "The Liver Clinic is located at 907 South Perry Street, Suite 260, Spokane, WA 99202. " else response.write "The Transplant Clinic is located on the 3rd floor of the Medical Center. "%> <b>Please bring current medication list to your clinic appointment.</b></li>
						</ul>
						<p>
						<br>If you have any questions or concerns, or if you need to reschedule this appointment, please do not hesitate to contact me at <%=objRSPCC("Phone")%>.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
						<br>
						<br>
						<br>
						<br>
						
						
						
<%objRS1.Close
		Set objRS1 = Nothing


'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
