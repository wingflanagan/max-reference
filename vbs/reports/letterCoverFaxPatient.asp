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
		
				<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim strOpen
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objRS4

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from PatientDemographic"
                    strOpen = strOpen & " where PatientID='"&Request.QueryString("ID")&"' "
                    objRS.Open strOpen , Oconn, 1, 3
                    
                    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3%>
					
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
						<tr><td ><font size=+1>To:</td>
							<td><font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%> </td>
							<td ><font size=+1>From: </td>
							<td><font size=+1><%if objRS4.EOF then response.Write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe") else response.Write objRS4("EmployFName")&" "& objRS4("EmployLName")&", "&objRS4("Prefixe")%></td>
						</tr>
						<tr><td><font size=+1><br>Phone:</td>
							<td><font size=+1><br><%=objRS("HomePhone")%></td>
							<td ><font size=+1><br>Phone: </td>
							<td> <font size=+1><br><%if objRS4.EOF then response.Write objRS("Phone") else response.Write objRS4("Phone")%></td>
							
						</tr>
						<tr>
							<td><font size=+1><br>Fax:</td>
							<td><font size=+1> <br><%=objRS("Fax")%></td>
							<td><font size=+1><br>Fax: </td>
							<td> <font size=+1><br><%if objRS4.EOF then response.Write objRS("Fax") else response.Write objRS4("Fax")%></td>
							
						</tr>
						
						<tr><td width="20%"><font size=+1><br>Date: </td>
							<td width="30%"><font size=+1><br> <%=Date%></td>
								
							<td ><font size=+1><br>Pages: </td>
							<td> <font size=+1><br>______(including this cover page) </td>
						</tr>
						</table>
						
					<br><br><br>
					Comments:<br>
					<hr>
					<br><br>
					<hr>
					<br><br>
					<hr>
					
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
			<%
						
					'Close and dereference database objects
					objRS.Close
    				Set objRS = Nothing
	    			oConn.Close
					Set oConn = Nothing
			 %>

					</p>
	</body>

</html>

