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
					Dim ObjRS3
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim strInsert
					Dim strValues
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim txtMessage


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
	
	Set objRS3 =  Server.CreateObject("ADODB.Recordset")
	objRS3.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3		
	
	'Add the communication as the View and Add Communication button was pressed	
	If Request.Form("btnSubmit")="View and Add Communication" then
	                
	                txtMessage = ""
	                if Request.Form("txtLabs")=1 then
					txtMessage = " Perform the attached labs at your facility and fax results. "&Request.Form("txtText")
					elseif Request.Form("txtLabs")=2 then 
					txtMessage = " Fax the last 3 full sets of lab results. "&Request.Form("txtText") 
					elseif Request.Form("txtLabs")=3 then
					txtMessage = " Fax the remaining lab results from "&Request.Form("txtLabDate")&". "&Request.Form("txtText")
					end if 
					if Request.Form("txtOption")=1 then 
					txtMessage = txtMessage&" Discard any other lab slips that this patient may already have in Blood Draw."
					End If
					  	
	                'Set required variables
					adCmdText = 1
					
	                'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "
					
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "
				
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "
					
					if Request.Form("txtLaboratory")=1 then 
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Fax to local lab: "&newstr(objRS("Laboratory"))&"."&txtMessage&"' "
					Else
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Fax to local lab: "&newstr(objRS("Laboratory2"))&"."&txtMessage&"' "
					End If
					

					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing        
	
	End If%>					
	
	%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr><td><font size=+3>CONFIDENTIAL</font>
										<br><font size=+2>TRANSPLANT SERVICES
										<br>1959 NE Pacific Street, Box 356174
										<br>Seattle, WA 98195</font></td>
							<td></td>
						</tr>
						</table>
											
					<hr size=5 color=black>
						<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>
						
						<br><br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td rowspan="3"><font size=+2>To: <%if Request.Form("txtLaboratory")=1 then response.write objRS("Laboratory") else response.write objRS("Laboratory2")%></td>
							<td ><font size=+2>From: <%=objRS3("EmployFName")&" "& objRS3("EmployLName")%>, <%=objRS3("Prefixe")%></td>
						</tr>
						<tr>
							<td ><font size=+2><br>Phone: <%=objRS3("Phone")%></td>
						</tr>
						<tr>
							
							<td><font size=+2><br>Fax: <%=objRS3("Fax")%></td>
						</tr>
						
						<tr><td width="50%"><font size=+2><br>Date: <%=Date%></b></td>
							<td width="50%"><font size=+2><br>Pages: <%=Request.Form("txtPages") %>
														<br>(including this cover page)</td>
						</tr>
						<tr><td colspan="2"><font size=+2><br>Regarding Patient: <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("LastName")&", DOB: "&objRS("DOB")%></b></td>
							
						</tr>
						</table>
				<%if Request.Form("txtOrder")="1" then %>		
				        <center><font size=+2><b>Please perform the attached labs at your facility</b></font></center>
				<%else %>		
						<br>
					<center><font size=+2><b>
					<%if Request.Form("txtLabs")=1 then %>
					Please perform the attached labs at your facility and fax results to <%=objRS3("Fax")%>.
					<%elseif Request.Form("txtLabs")=2 then %>
					Please fax to <%=objRS3("Fax")%> the last 3 full sets of lab results. 
					<%elseif Request.Form("txtLabs")=3 then %>
					Please fax to <%=objRS3("Fax")%> the remaining lab results from <%=Request.Form("txtLabDate") %>.
					<%end if %>
				
												
						<br /><%=Request.Form("txtText") %>
						
						<%if Request.Form("txtOption")=1 then %>
					    <br />Please discard any other lab slips that this patient may already have in Blood Draw.
					    <%end if %>
						</font>	
						
						<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select * from Attendings where UPIN='"&Request.Form("txtMDUpin")&"' ", Oconn, 1, 3 %>	
							<br><br />
							<br>Ordering physician: <%=objRS4("FullName")%>, MD
							<br>NPI: <%=objRS4("NPI")%>
							
							</b></center>
						
					<br>
					<center>Please continue to fax future lab results to Dr. <%=objRS4("FullName")%> at <b>206-598-8740
					<br>And to Dr. <%=objRS("FName")&" "& objRS("LName")%>
					<%If Len(objRS("Address1"))>0 then response.Write "<br>"&objRS("Address1")%>
					<%If Len(objRS("Address2"))>0 then response.Write "<br>"&objRS("Address2")%>
					<br>Phone: <%=objRS("MDPhone")%> Fax: <%=objRS("MDFax")%>
					</b></center>
					<br>
					<%objRS4.Close
					Set objRS4 = Nothing %>	
			<%end if %>		
					<hr>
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
					
						
					
					<%if Request.Form("txtOrder")="1" then %>				
	<br><p style="page-break-before: always">
	<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
	<center>PHYSICIAN LAB ORDERS AND INSTRUCTIONS</center>
	<p>
	<br /><br /><font size=+1>Date: <%=Date%>
	<p>
	<br /><br />Patient Information: <b><%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("LastName")&", DOB: "&objRS("DOB")%></b>
	<ul>
	<li><font size=+1>Please draw monthly transplant sampler until patient is transplanted</li>
	<li><font size=+1>10cc red top will be provided by patient</li>
	<li><font size=+1>Please do not cover/change label</li>
	<li><font size=+1>Please <b>add the draw date to tube</b></li>
	<li><font size=+1>Patient will be responsible to mail sampler to BloodWorks Northwest to maintain active listing on transplant waitlist</li>
	</ul>
	<br />
	<br />

	<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select * from Attendings where UPIN='"&Request.Form("txtMDUpin")&"' ", Oconn, 1, 3 %>	
							<br><br />
							<center><font size=+2>ICD 10 code: N18.6
							<br /><br />Ordering physician: <%=objRS4("FullName")%>, MD
							<br>Transplant Nephrologist
							<br>NPI: <%=objRS4("NPI")%>
							
							</center>
							
	<%objRS4.Close
		Set objRS4 = Nothing	%>
	
	
	<br /><br />
	<font size=+1>Nurse Coordinator Name: <%=objRS3("EmployFName")&" "& objRS3("EmployLName")%>, <%=objRS3("Prefixe")%> (Phone: <%=objRS3("Phone")%>)
	<br /><br /><br />
	<font size=+1>Nurse Coordinator Signature: 
	<br />
	<br />
	<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
	<tr>
	<td align="right">Transplant Services<br />1959 NE Pacific Street, Box 356174<br />Seattle, WA 98195-6174</td>
	</tr>
	</table>
	
	<%end if %>
	

<%
'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing	
		
		objRS3.Close
		Set objRS3 = Nothing	
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
