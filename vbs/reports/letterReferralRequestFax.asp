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

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
<%

	Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.qLocalLab"
		strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" and ReferralID='"&Request.Form("txtRefID")&"' and (Inactive = 0 or Inactive is null) and (Referring =1 or Referring is null) "
	
	objRS.Open strOpen , Oconn, 1, 3
								
	
	%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr><td colspan="2"><font size=+3>CONFIDENTIAL</font>
										<br><font size=+2>TRANSPLANT SERVICES
										<br>1959 NE Pacific Street, Box 356174
										<br>Seattle, WA 98195</font></td>
							
						</tr>
						</table>
											
					<hr size=5 color=black>
						<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>
						
						<br><br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td ><font size=+1>To: Dr. <%=objRS("FName")&" "& objRS("LName")%></td>
							<td ><font size=+1>From: <%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%></td>
						</tr>
						<tr><td ><font size=+1><br>Organization: <%=objRS("Address1")&" "&objRS("Address2")%></td>
							<td ><font size=+1><br>Phone: <%=objRS("Phone")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Phone: <%=objRS("MDPhone")%></td>
							<td><font size=+1><br>Fax: <%=objRS("Fax")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Fax: <%=objRS("MDFax")%></td>
							<td><font size=+1><br>Email: <%=objRS("Email")%></td>
						</tr>
						<tr><td width="50%"><font size=+1><br>Date: <%=Date%></b></td>
							<td width="50%"><font size=+1><br>Pages: 2
														<br>(including this cover page)</td>
						</tr>
						</table>
						
						<br>
					
					<hr>
					<br>
					<center>Referral Request-see attachment
					<br><b><font size=+2>UW Transplant Services-Kidney/Pancreas</font></b>
					<br>Long Term Follow-up Clinic</center>
					<br>
					<font size=+1>Hello Dr. <%=objRS("LName")%>,
					<br>With your permission, we are scheduling this patient to be seen in the LTFU clinic. We would appreciate your consent. Thank you.
					</font>
					<br>
					<br>
					<br>
					<table border=1 ID="Table1">
					<tr><td>
					<font size=-2>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not
						the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication 
						in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile.
						<br><br><b>To the extent that </b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances
						that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.
						In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child
						to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom
						the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose.
					</td></tr>
								
					</table>	
	
<p style="page-break-before: always">

<font size=+1><b>Outpatient Clinic Referral Request - External Providers</b></font>
<br>
<br>
<b>Patient Information:</b>
<table border=1 width="100%" >
<tr><td>Patient Name (Last Name, First Name, Middle Initital):
		<br><b><%=objRS("LastName")&", "& objRS("FirstName")&", "&objRS("MiddleName")%></b></td>
	<td>Date:
		<br><b><%=Date%></b></td>
</tr>
<tr><td>Patient Home Telephone:
		<br><b><%=objRS("HomePhone")%></b></td>
	<td>Patient Alternate Telephone:
		<br><b><%=objRS("WorkPhone")&" "&objRS("CellPhone")&" "&objRS("AltPhone")%></td>
</tr>
<tr><td>Interpreter Needed? <b><% If objRS("Interpreter")=True Then Response.Write  " Yes" Else Response.Write " No"%>
		<br>Language: <b><%=objRS("PrimLanguage")%></td>
	<td>Date Of Birth:
		<br><b><%=objRS("DOB")%></td>
</tr>
</table>
<br>
<b>Referral FROM:</b>
<table border=1 width="100%" ID="Table4">
<tr><td>Referring Provider Name (Last Name, First Name, Middle Initital):
		<br><b>Dr. <%=objRS("FName")&" "& objRS("LName")%></td>
	
</tr>
<tr><td>Referring Provider Contact Telephone:
		<br><b><%=objRS("MDPhone")%></td>
	
</tr>
</table>
<br>
<b>Referral TO:</b>
<table border=1 width="100%" ID="Table5">
<tr><td>Specialty Clinic Name: <b>Transplant Services UWMC</b>
		<br><b>Long Term Follow-Up Clinic, Kidney/Pancreas</td>
	<td>Provider Name: <b>Dr. <%=objRS("FullName")%></b>
		<br><b>NPI: <%=objRS("NPI")%></td>
</tr>
<tr><td colspan="2">Referral/Urgency:
		<b><br><input type=checkbox ID="Checkbox1" NAME="Checkbox1" > Routine
		<br><input type=checkbox ID="Checkbox2" NAME="Checkbox2" > Urgent
		<br><input type=checkbox ID="Checkbox3" NAME="Checkbox3" > Emergent: Referring Provider must call Consulting Provider for emergent referrals.</td>
</tr>

</table>
<br>
<b>Reason for Referral:</b>
<table border=1 width="100%" ID="Table6">
<tr><td><b><input type=checkbox ID="Checkbox4" NAME="Checkbox2" Checked> Consultation</b><i> (Diagnosis/Treatment/Surgical Opinion)</i>:
		<br><b><input type=checkbox ID="Checkbox5" NAME="Checkbox2" > Transfer of Care</b><i> (Indicate condition or problem the specialist is being asked to manage)</i>:
	</td>
	
</tr>
<tr><td>Reason for request; include diagnosis:
		<br><b><%=Request.Form("txtRefReason")%></b><br>
		<b>Post <%=objRS("Organ")%> Transplant secondary to <%If Len(objRS("KPrimDx"))>0 then response.Write right(objRS("KPrimDx"), Len(objRS("KPrimDx"))-6)%>
		<br><br></td>
		
</tr>
</table>
<br>
<b>PLEASE COMPLETE:</b>

<table border=1 width="100%" ID="Table7">
<tr><td>PROVIDER SIGNATURE<br><br><br></td>
	<td>PRINT NAME<br><br><br></td>
	<td>PAGER<br><br><br></td>
	<td>NPI<br><br><br></td>
	<td>DATE<br><br><br></td>
	<td>TIME<br><br><br></td>
</tr></table>
<br>

<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above" ID="Table9">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>UW Medicine</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>OUTPT CLN REFERRAL Worksheet</b>
								<br><b>DO NOT SCAN OR FILE IN MEDICAL RECORD</b>
								<br>
								<br><i><font size=+1><center>Please destroy<br>after EPIC input!</center></i>
								</td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
								<tr>
								<td><font size=-2><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></font></td></tr>
								</table>
								</td>
								</tr>
								</table>
<%
'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
