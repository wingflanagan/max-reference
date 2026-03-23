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
					Dim objRSPCC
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
						<tr><td colspan="2"><font size=+3>CONFIDENTIAL</font>
										<br><font size=+2>TRANSPLANT SERVICES
										<br>1959 NE Pacific Street, Box 356175
										<br>Seattle, WA 98195</font></td>
							
						</tr>
						</table>
											
					<hr size=5 color=black>
						<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>
						
						<br><br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td ><font size=+1>To: Dr. <%=objRS("FName")&" "& objRS("LName")%></td>
							<td ><font size=+1>From: <%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")&", PCC" %></td>
						</tr>
						<tr><td ><font size=+1><br>Organization: <%=objRS("Address1")%></td>
							<td ><font size=+1><br>Phone: <%=objRSPCC("Phone")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Phone: <%=objRS("MDPhone")%></td>
							<td><font size=+1><br>Fax: <%=objRSPCC("Fax")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Fax: <%=objRS("MDFax")%></td>
							<td><font size=+1><br></td>
						</tr>
						<tr><td width="50%"><font size=+1><br>Date: <%=Date%></b></td>
							<td width="50%"><font size=+1><br>Pages: 
														<br>(including this cover page)</td>
						</tr>
						</table>
						
						<br>
					<font size=+1>Comments:
							<br><b>Annual post-liver transplant follow-up test request for patient: <%=objRS("FirstName")&" "& objRS("LastName")%>
							<br>D-O-B: <%=objRS("DOB")%>. Requesting physician: Scott Biggins, MD, NPI: 1861443145
							<br>Diagnosis: <%if len(objRS("PrimDx"))>0 then response.Write Right(objRS("PrimDx"), Len(objRS("PrimDx"))-7)%> 
							<br>Patient scheduled for the UW Transplant Clinic on <%if not objRS1.EOF then response.Write objRS1("DateScheduled")%>
							</b>
							
					<br>
					<br>
					<table border=1 >
					<tr><td>
					<font size=-1>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not
						the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication 
						in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile.
						<br><br><b>To the extent that </b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances
						that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.
						In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child
						to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom
						the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose.
					</td></tr>
								
					</table>	
						
<%objRS1.Close
		Set objRS1 = Nothing


'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
		
		objRSPCC.Close
		Set objRSPCC = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
