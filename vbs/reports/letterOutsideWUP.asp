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
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objRS1
					Dim objParm
					Dim objParm1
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
' * Step1: Display the letter for pre tx liver patient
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
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<font size=+1><%=FormatDateTime(Date,1)%>
						<br />
						<br />
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>:
						<br>
						<br>Our medical team at University of Washington Liver Transplant Program would like to remind you that the following local tests/studies are due to complete your transplant evaluation:
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select * from AdditionalStudies Where (ReferralID =" & Request.QueryString("Referral")&" and (StudyDate is null or StudyDate>'"&date()&"') and (atUW is null or atUW='0') ) order by SortBy, Study", oConn, 1, 3
                         %>
                        <br />
                        <%Do While not objRS2.EOF%>
                        <b><br />- <%= objRS2("Study")&" "&objRS2("Other")%><%if Len(objRS2("Findings"))>0 then response.write " :"&objRS2("Findings") %><%if len(objRS2("StudyDate"))>0 then response.write " <i>(scheduled for "&objRS2("StudyDate")&")</i>" %></b>
                        
                        <%objRS2.MoveNext
							Loop%>
						
						
						<%objRS2.Close
							Set objRS2 = Nothing %>
						
						<br />
						<br />Please call me with any questions at <%=objRS("Phone")%>, and fax results to 206-598-5334.
						<br>
						<br />
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%>
						<br>Clinical Transplant Coordinator
						<br>University of Washington Medical Center
						
					
						
					
				<%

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
