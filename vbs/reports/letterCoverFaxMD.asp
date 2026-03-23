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
					Dim strSQL4
					Dim objRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim strInsert
					Dim Counter
					Dim strValues
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1

        'Set required variables
		adCmdText = 1

	Set objRS = Server.CreateObject("ADODB.Recordset")
	
	If Request.Form("txtMDID")="All above" then
	
	    strOpen = "Select * from max_adm.qLocalLab"
	    strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" and ReferralID='"&Request.Form("txtRefID")&"'  "
	    
	    objRS.Open strOpen , Oconn, 1, 3
	Else
	    strOpen = "Select * from max_adm.qLocalLab"
	    strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" and PhysicianID='"&Request.Form("txtMDID")&"' and ReferralID='"&Request.Form("txtRefID")&"'  "
	
	     objRS.Open strOpen , Oconn, 1, 3
	End If
	
  response.write objRS("PtAddress2")
	
	
	
	
	'Add the communication as the View and Add Communication button was pressed	
	If Request.Form("btnSubmit")="View and Add Communication" then
	
	                'Set required variables
					adCmdText = 1
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeID='"&Request.Form("txtNurseID")&"' ", Oconn, 1, 3
					
	                'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "
					
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "
				
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "
					
					strInsert = strInsert & ", Message"
                      If Request.Form("txtMDID")="All above" then
					
					      Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qProviders"
							objCmd2.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd2.Parameters.Append objParm1

							Set objRS1 = objCmd2.Execute
					
					    strValues = strValues &", 'Fax to "
					    
					    Do While Not objRS1.EOF
					    if len(objRS1("Prefixe"))>0 then
					    strValues = strValues &CStr(newstr(objRS1("FName")))&" "& CStr(newstr(objRS1("LName")))&", "& CStr(newstr(objRS1("Prefixe")))&"; "
				        Else
				        strValues = strValues &CStr(newstr(objRS1("FName")))&" "& CStr(newstr(objRS1("LName")))&", MD; "
				        End If
				        objRS1.MoveNext
					    Loop
				       
				        strValues = strValues &CStr(newstr(Request.Form("txtComments")))&"' "   
				        
				           objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd2 = Nothing			                         
				   Else
                        if len(objRS("MDTitle"))>0 then
					    strValues = strValues &", 'Fax to "&CStr(newstr(objRS("FName")))&" "& CStr(newstr(objRS("LName")))&", "& CStr(newstr(objRS("MDTitle")))&": "&CStr(newstr(Request.Form("txtComments")))&"' "
				        Else
				        strValues = strValues &", 'Fax to "&CStr(newstr(objRS("FName")))&" "& CStr(newstr(objRS("LName")))&", MD: "&CStr(newstr(Request.Form("txtComments")))&"' "
				        End If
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
					
					 objRS4.Close
					Set objRS4 = Nothing     
	
	End If			


strSQL4 = "Select * from Employees Where EmployeeID='"&Request.Form("txtNurseID")&"' "
Set objRS4 = Server.CreateObject("ADODB.Recordset")
objRS4.Open strSQL4, Oconn, 1, 3

If not objRS4.EOF then
'need to add this in order to execute the recordset before entering the loop
if objRS4("Admin") then response.write ""
End IF

If Request.Form("txtMDID")="All above" then
	
	                
	                       Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qProviders"
							objCmd2.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd2.Parameters.Append objParm1

							Set objRS1 = objCmd2.Execute
							
							   Do While Not objRS1.EOF%>
							 
							 
							 <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr><td colspan="2"><font size=+3>CONFIDENTIAL</font>
										<br><font size=+2>TRANSPLANT SERVICES
										<br>1959 NE Pacific Street, 
										<%if objRS("Organ")="Liver" then%>
										 Box 356175
										 <% else%>
										 Box 356174
										 <%end if %>
										<br>Seattle, WA 98195</font></td>
							
						</tr>
						</table>
						
					<hr size=5 color=black>
						<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>
						
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td ><font size=+1>To: <%=objRS1("FName")&" "& objRS1("LName")%><%if len(objRS1("Prefixe"))>0 then response.write ", "&objRS1("Prefixe") else response.write ", MD" %></td>
							<td ><font size=+1>From: <%if objRS4.EOF then response.Write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe") else response.Write objRS4("EmployFName")&" "& objRS4("EmployLName")&", "&objRS4("Prefixe")%></td>
						</tr>
						<tr><td ><font size=+1><br>Organization: <%=objRS1("Address1")&" "&objRS1("Address2")%></td>
							<td ><font size=+1><br>Phone: <%if objRS4.EOF then response.Write objRS("Phone") else response.Write objRS4("Phone")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Phone: <%=objRS1("Phone")%></td>
							<td><font size=+1><br>Fax: <%if objRS4.EOF then response.Write objRS("Fax") else response.Write objRS4("Fax")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Fax: <%=objRS1("Fax")%></td>
							<td><font size=+1><br>Email: <%if objRS4.EOF then response.Write objRS("Email") else response.Write objRS4("EmployeeLogin")&"@uw.edu"%></td>
						</tr>
						<tr><td width="50%"><font size=+1><br>Date: <%=Date%></b></td>
							<td width="50%"><font size=+1><br>Pages: <%=Request.Form("txtPages")%>
														<br>(including this cover page)</td>
						</tr>
						<tr><td colspan="2"><font size=+1><br>Regarding Patient: <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("LastName")&", DOB: "&objRS("DOB")%></b></td>
							
						</tr>
						</table>
						
						<br><br>
						
						<%if len(Request.Form("txtComments"))>0 then %>
						Comments:<br>
						<b><font size=+1><%=Replace(Request.Form("txtComments"),vbCrLf,"<BR>")%></font></b>
						<%else%>
					<hr>
					<br><br>
					<hr>
					<%end If%>
					<br>
					<hr>
					
					<br>
					<br>
					<table border=1 ID="Table6">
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
							 
					<br><p style="page-break-before: always">		 
							 
							<% objRS1.MoveNext
					           Loop
				       			       
				        
				             objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd2 = Nothing
	
	Else%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr><td colspan="2"><font size=+3>CONFIDENTIAL</font>
										<br><font size=+2>TRANSPLANT SERVICES
										<br>1959 NE Pacific Street, 
										<%if objRS("Organ")="Liver" then%>
										 Box 356175
										 <% else%>
										 Box 356174
										 <%end if %>
										<br>Seattle, WA 98195</font></td>
							
						</tr>
						</table>
						
					<hr size=5 color=black>
						<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>
						
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td ><font size=+1>To: <%=objRS("FName")&" "& objRS("LName")%><%if len(objRS("MDTitle"))>0 then response.write ", "&objRS("MDTitle") else response.write ", MD" %></td>
							<td ><font size=+1>From: <%if objRS4.EOF then response.Write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe") else response.Write objRS4("EmployFName")&" "& objRS4("EmployLName")&", "&objRS4("Prefixe")%></td>
						</tr>
						<tr><td ><font size=+1><br>Organization: <%=objRS("Address1")&" "&objRS("Address2")%></td>
							<td ><font size=+1><br>Phone: <%if objRS4.EOF then response.Write objRS("Phone") else response.Write objRS4("Phone")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Phone: <%=objRS("MDPhone")%></td>
							<td><font size=+1><br>Fax: <%if objRS4.EOF then response.Write objRS("Fax") else response.Write objRS4("Fax")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Fax: <%=objRS("MDFax")%></td>
							<td><font size=+1><br>Email: <%if objRS4.EOF then response.Write objRS("Email") else response.Write objRS4("EmployeeLogin")&"@uw.edu"%></td>
						</tr>
						<tr><td width="50%"><font size=+1><br>Date: <%=Date%></b></td>
							<td width="50%"><font size=+1><br>Pages: <%=Request.Form("txtPages")%>
														<br>(including this cover page)</td>
						</tr>
						<tr><td colspan="2"><font size=+1><br>Regarding Patient: <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("LastName")&", DOB: "&objRS("DOB")%></b></td>
							
						</tr>
						</table>
						
						<br><br>
						
						<%if len(Request.Form("txtComments"))>0 then %>
						Comments:<br>
						<b><font size=+1><%=Replace(Request.Form("txtComments"),vbCrLf,"<BR>")%></font></b>
						<%else%>
					<hr>
					<br><br>
					<hr>
					<%end If%>
					<br>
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
	

<%End if
'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing	
		objRS4.Close
		Set objRS4 = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>






					
					
					