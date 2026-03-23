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
					Dim objRS2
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                    Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3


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
					If Len(Request.QueryString("Referral"))>0 then
					objParm.Value = Request.QueryString("Referral")
					Else
					objParm.Value = Request.Form("txtRefID")
					End IF


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If objRS("Organ")="Liver" then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<br><hr>
						<p><%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				
					    <p>
						<br>Our clinic has received a referral from Dr.<%=objRS("ReferrerLName")%>. Please call <%=objRS2("Phone")%> to schedule an appointment. We would appreciate a reply within 7 days of receipt of this letter.
						
						<br>
						
						<br>If our services are no longer necessary, or the medical condition has resolved, we would still appreciate a telephone call in order to update our records. If you have already made this appointment, please disregard this reminder.
						<br> 
						<br>
						Your provider feels that this appointment is an important part of your health care. We would be happy to answer any questions or concerns you may have.
						<br>					
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%>
						<br>Program Coordinator
						<br>UWMC Liver Care Services
						
				<%ELseIf objRS("Organ")="Intestine" then%>
						<p>
						<br>
						<br>
						<br>
						<br>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				
					<p>
						<br>Our clinic has received a referral from Dr.<%=objRS("ReferrerLName")%>. Please call 206-598-8288 to schedule an appointment. We would appreciate a reply within 7 days of receipt of this letter.
						
						<br>
						
						<br>If our services are no longer necessary, or the medical condition has resolved, we would still appreciate a telephone call in order to update our records. If you have already made this appointment, please disregard this reminder.
						<br> 
						<br>
						Your provider feels that this appointment is an important part of your health care. We would be happy to answer any questions or concerns you may have.
						<br>					
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Terry Way
						<br>Program Coordinator
						<br>UWMC Intestine Care Services		
					
				<%Else%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br>
						<br>
						<br>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				
						<p>
						<br>We have received a referral from your doctor, Dr.<%=objRS("ReferrerLName")%>. If you would like to have an appointment, please call 206-598-0667 to schedule an appointment. 
						
						<br>
						
						<br>If our services are no longer necessary, or the medical condition has resolved, we would still appreciate a telephone call in order to update our records. If you have already made this appointment, please disregard this reminder.
						<br> 
						<br>
						Your provider feels that this appointment is an important part of your health care. We would be happy to answer any questions or concerns you may have.
						<br>					
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Eloise Mudaliar
						<br>Patient Care Coordinator
						<br>UWMC Kidney Care Services
						
							
					
				<%	End If

				'Close and dereference database objects
                    objRS2.Close
					Set objRS2 = Nothing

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
