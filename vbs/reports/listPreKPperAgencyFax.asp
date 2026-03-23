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
					Dim strSQL4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim objRS2
					Dim objRS3
					Dim strSQL2
					Dim strSQL3
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim apptDt
					Dim strSQL5
					Dim objRS5
					Dim strSQL6
					Dim sql
					Dim MDName
					Dim objRS6
					Dim objCmd3
					Dim PtStatus
					Dim objRS
					Dim adText
					DIm strSQL
					Dim conn_mind
					Dim Counter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1

                    'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					%>

<%

		
        Set objRS =  Server.CreateObject("ADODB.Recordset")
		objRS.Open "Select * from max_adm.listKPperNCperAgency where Address1 = '"&Request.Form("txtAgency")&"' and EmployFName = '"&Request.Form("txtNC")&"' ORDER BY LName, Status, PatientStatus", Oconn, 1, 3
	
	    If objRS.EOF then
	    response.write "<font color=red>NO PATIENTS FOUND</font>"
	    Else
		MDName = objRS("LName")
		End If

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
						<tr><td ><font size=+1>To: <%=objRS("Address1")%></td>
						    <%if Request.Form("txtNC")="Arlyn2" then %>
							<td ><font size=+1>From: Arlyn Alm, RN</td>
							<%else %>
							<td ><font size=+1>From: <%=objRS("EmployFName")&" "&objRS("EmployLName")&", RN" %></td>
							<%end if%>
						</tr>
						<tr><td><font size=+1><br>Phone: <%=objRS("MDPhone")%></td>
							<td ><font size=+1><br>Phone: <%=objRS("Phone")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>Fax: <%=objRS("MDFax")%></td>
							<td><font size=+1><br>Fax: <%=objRS("Fax")%></td>
						</tr>
						
						<tr><td width="50%"><font size=+1><br>Date: <%=Date%></td>
							<td width="50%"><font size=+1><br>Pages: <input type=text  size=3 >
														<br>(including this cover page)</td>
						</tr>
						</table>
						<br>
					<hr size=2 color=black>
					
					<br>
						<b><%=Replace(newstr(Request.Form("txtFaxMessage")),vbCrLf,"<BR>") %></b>
						
					<hr size=1 color=black>	
					<br >Brief description of the following Pre-transplant Phases and Statuses:
					<br ><br >ACTIVE - Patient registered in the National Deceased Donor Waiting List with UNOS. Eligible to accept deceased donor offers
					<br >STATUS 7 - Patient registered in the National Deceased Donor Waiting List with UNOS. Patient is INACTIVE , NOT eligible for organ offers at this time due to medical, insurance and psych-social barriers
					<br >STATUS 7 LKD SURGERY OR LKD W/UP - Patient registered in the National Deceased Donor Waiting List with UNOS. Patient is INACTIVE due to a living donor in work/up
					<br >APPROVED - Patient medically cleared for transplant. NOT yet registered in the National Deceased Donor Waiting List with UNOS
					<br >DEFERRED - Patient seen for initial evaluation. Required transplant work-up pending completion
					<br >NEW REFERRAL - Patient referral received, awaiting to complete initial evaluation		
													
					<br>
					<hr size=2 color=black>
					<br>
	<table border=0 cellpadding="0" cellspacing="0" width="100%">		
	<tr><td colspan="7">
	
	<font face="Arial Black"><font size=+1><%="Dr. "&objRS("FName")&" "&objRS("LName")%><br /><br /></font></td></tr>
  
			
			<%if Request.Form("txtNC")="Arlyn" then %>
			<tr ><td><font face="Arial Black">Patient Name</font></td>
			    <td><font face="Arial Black">Patient Status</font></td>
				<td><font face="Arial Black">Living Donor Info</font></td>
				<td><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%else %>
			<tr ><td><font face="Arial Black">Patient Name</font></td>
			    <td><font face="Arial Black">Organ Referral</font></td>
				<td><font face="Arial Black">Patient Status</font></td>
				<td><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%end if %>
			<tr><td colspan="7"><hr></td></tr>			
	</Table>					
	<%Do while not objRS.EOF %>
		
	<%if not MDName = objRS("LName") then
	    MDName = objRS("LName")
	 %>	
	 <br><p style="page-break-before: always">
	<table border=0 cellpadding="0" cellspacing="0" width="100%">	 		
	<tr><td colspan="7"><font face="Arial Black"><font size=+1><%="Dr. "&objRS("FName")&" "&objRS("LName")%><br /><br /></font></td></tr>
  
			<%if Request.Form("txtNC")="Arlyn" then %>
			<tr ><td><font face="Arial Black">Patient Name</font></td>
			    <td><font face="Arial Black">Patient Status</font></td>
				<td><font face="Arial Black">Living Donor Info</font></td>
				<td><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%else %>
			<tr ><td><font face="Arial Black">Patient Name</font></td>
			    <td><font face="Arial Black">Organ Referral</font></td>
				<td><font face="Arial Black">Patient Status</font></td>
				<td><font face="Arial Black">Updates/Comments</font></td>
			</tr>
			<%end if %>
			<tr><td colspan="7"><hr></td></tr>
	</table>		
		<%End if
			
			
				  

			strSQL6 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS6 = Server.CreateObject("ADODB.Recordset")
			objRS6.Open strSQL6, Oconn, 1, 3
			
			%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">	
			<%if objRS("Status")="Activated" then %>
			<tr >
			<%elseif  InStr(objRS("PatientStatus"),"Deferred")>0 or InStr(objRS("PatientStatus"),"Pending")>0 then %>
			<tr >
			<%else %>
			<tr >
			<%end if %>
				<td width="20%"><font face="Arial Black"><%=objRS("PatientName")%><br />DOB: <%=objRS("DOB")%></font></td>
				<%if Request.Form("txtNC")<>"Arlyn" then %>
				<td width="15%"><%=objRS("ReferralDate")&" for "&objRS("Organ")%></td>
				<%end if %>
				<td width="15%"><font face="Arial Black"><%=objRS("PatientStatus")%></font><%If not objRS6.EOF and objRS("Status")="Activated" then Response.Write "<br>Listing date: "&objRS6("StartDate")%><%if Len(objRS("FirstDialysis"))>0 then response.write "<br>Dialysis start: "&objRS("FirstDialysis")  %><%If Len(objRS("GFRQualDate"))>0 then response.write "<br>GFR listing Date: "&objRS("GFRQualDate")%><%if objRS("CPRA")>0 then response.write "<br><b>CPRA: "&objRS("CPRA")&"</b>"  %></td>
				
				<%if Request.Form("txtNC")="Arlyn" then %>
				        <td width="15%">
				      
				        <%=objRS("LKDinfo")%> </td>
				       
				        <td width="35%">
        								               							
				     
				       <b> <%=objRS("OutsideWUComment")%></b> </td>
				       
				<%else %>
				        <td width="15%">
        				<b><%=objRS("OutsideWUComment")%> </b></td>
				        
				
				<%end if %>
			</tr>
			<tr><td colspan="7"><hr></td></tr>
				</table>
			<%							
				objRS6.Close
				Set objRS6 = Nothing
			
			objRS.MoveNext
			
			Loop%>
			
			
			
		
			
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
			
<%

		'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
