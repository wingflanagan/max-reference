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

					If not objRS.EOF then%>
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
					<%If objRS("Organ")="Liver" then%>
					<p>
						<br>This letter is to confirm your telephone consult with the liver transplant clinic at the University of Washington Medical Center. Please contact me if you have any questions or concerns.
						<br>
						
						<br>
						<br>
						<br>
						<br><br><br><u><font size=+2><%=FormatDateTime(objRS("LiverClinicDate"),1)%></font></u>
						<br>
						
						<p>
						<br><u><b><%=FormatDateTime(objRS("ClinicTime"),4)%>AM - Liver Transplant Clinic Telephone Consult</b></u>	
						<br>
						<br>
						<ul>
						<li>Please be ready to receive a call from our Transplant Hepatologist on this date and time.</li>
						</ul>
						<p>
						
						<br>					
						<br>Thank you in advance for your cooperation. The transplant team looks forward to your consult. If you have questions or need to reschedule, please do not hesitate to contact me directly at 206-598-8288.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Terry Way
						<br>Program Coordinator
						<br>Liver Care Line
						
					
				<%	End If
				
				End if

				'Close and dereference database objects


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
