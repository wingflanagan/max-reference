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
<%Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.ListWaitAnniversary"
	If Request.Form("txtStatus")="Active" then
		strOpen = strOpen & " where startMonth='"&Request.Form("txtMonth")&"' and UNOSStatus='' "
	ELSE
		strOpen = strOpen & " where StartMonth='"&Request.Form("txtMonth")&"' and UNOSStatus='On hold' "
	End If
	objRS.Open strOpen , Oconn, 1, 3
	
	
		Do while not objRS.EOF %>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>I hope this letter finds you well and you continue to be excited about transplant! 
						<%if objRS("UNOSStatus")="On hold" then%>
						Although your status on the deceased-donor kidney-list is currently on hold, 
						<%else%>
						Because you are active on the deceased-donor kidney-list, 
						<%end if%>
						
						it is important that the contact information we have for you is accurate.
						in order to find you when a potential donor is identified. <b>UNOS allows only one hour for the Transplant Center to contact you when you are identified as a candidate for transplant.</b> To help us find you complete 
						the enclosed Demographic Information Update form. Also, we would like to stay informed about who will be helping you at home after the transplant. Please fill out the enclosed Post-Transplant Care Plan worksheet and 
						return both forms in the self-addressed, stamped envelope that is provided. Thank you! 
						<br>
						<br>As a reminder, please make sure that when you receive that mailer from the Histocompatibility Lab in Seattle that you have your blood drawn and the sample mailed back to them immediately. If you do not have a recent 
						blood sample in the Histocompatibility Lab, you may be bypassed for a kidney offer.
						<br>
						<br>We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, your outcome would be significantly better from a living donor. The average waiting times for transplant 
						for a person with type A blood is 2 years, for type O blood 3-4 years and type B blood >4 years. If you would like us to forward information about living donor program to you or someone you know please contact us.
						We can be reached at 206-598-6994 if you have any questions.

						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Carol Arp, RN
						<br>Clinical Transplant Coordinator
						<br>UWMC Transplant Services
						<br>
						<br>
						<b><font size=-2>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC 1-206-598-6994. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. Listing at other centers in the Seattle or Spokane area will not change your waiting time as all 
						of these programs have patients on the same list. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						You may check the UNOS website at <u>www.unos.org</u> to determine the waiting times for different regions of the country.
						If you would like additional information on these options, please contact your transplant coordinator at 206-598-6994.
						</font></b>
						<br><p style="page-break-before: always">
<%objRS.MoveNext
			Loop

'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
