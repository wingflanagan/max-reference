<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>


<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >

		<% 'Declare variables needed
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


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' ***************************************************************************************************
			

	Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.qLocalLab"
		strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" and ReferralID='"&Request.Form("txtRefID")&"'  "
	
	objRS.Open strOpen , Oconn, 1, 3
								
	
	%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						
						
					

						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("PtAddress")&" "&objRS("PtAddress2")%>
						<br><%=objRS("PtCity")&", "&objRS("PtState")&"  "&objRS("PtZip")&" "&objRS("PTZipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					
						
						<br>
						<%if Request.Form("txtAddLabs")=1 then %>
					Please add these labs to your next standing lab draw.
					<%elseif Request.Form("txtAddLabs")=2 then %>
					Please use these labs for your next standing lab draw. 
					<%elseif Request.Form("txtAddLabs")=3 then %>
					Please use these labs for your next standing lab draw in <%=Request.Form("txtLabweeks") %> week(s).
					<%end if %>
						
						<br>
						<br>Thank you.
						
						<br>
						<br>
						<br>Post Liver Transplant Nurse Coordinator
						<br><%=objRS("Phone")%>
						<br>UWMC Transplant Services
						<br>
						<br>
						<hr>
					
						
						<br>TO LABORATORY: <%=objRS("Laboratory")%>
						<br>
						<br>Please perform the attached labs at your facility and fax the results
						<br><center><b><font size=+1>to 206-598-8740</font></b></center>
						<br>
						<br>Please <i>only </i>notify us if results are critical. You may contact the following transplant RN via telephone on Monday - Friday, 7:00am-3:30pm.
						<br>After hours, please call the UWMC Paging Operator at 206-598-6190 and ask for the Transplant Renal Fellow on-call.
						<br>
						<br>Post Liver Transplant Nurse Coordinator
						<br>Phone: <%=objRS("Phone")%>
						<br>
						<br>
						The primary physician requesting the lab orders is:
						<br>
						<br><%=objRS("FullName")%>, MD
						<br>NPI: <%=objRS("NPI")%>
						<br>
						<br>
						Mailing Address: 
						<br>1959 NE Pacific Street
							<br>BOX 356174
							<br>Seattle, WA 98195
						<br>
						<br>We thank you for your services.
						 
				<%	

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
				

					oConn.Close
					Set oConn = Nothing
			%>
			
			

	</body>

</html>
