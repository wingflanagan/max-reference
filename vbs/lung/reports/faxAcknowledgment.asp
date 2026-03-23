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
					Dim objRS1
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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterLungPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>



						</p>
							<br>
							
													
						<br>
						<table>
						<tr><td width="65%"></td>
						<td width="35%" align=right><img src="UWMedicine.gif"></td></tr>
						<tr><td></td>
						<td align=right><i><b style='mso-bidi-font-weight:normal'><istyle='mso-bidi-font-style:normal'><span style='font-size:16.0pt;font-family:
"Franklin Gothic Medium";mso-fareast-font-family:"Times New Roman";mso-bidi-font-family:
"Times New Roman";mso-ansi-language:EN-US;mso-fareast-language:EN-US;
mso-bidi-language:AR-SA'>Department of Surgery</span></i></b></td></tr>
						<tr>
						<tr></tr>
						<td></td>
						<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>
						<tr><td>Date <%=Date%></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175<br>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td>
						</tr>
						</table>
				
						<br><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%>
						<br><%If Len(objRS("ReferrerAgency"))>0 then response.Write objRS("ReferrerAgency")%>
						<br><%If Len(objRS("ReferrerAddress"))>0 then response.Write objRS("ReferrerAddress")%>
						<br><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%>
						<br>Fax <%=objRS("ReferrerFax")%>
						<br>
						<br>
						<br>RE: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>
						<br>
						<br>
						<br>Dear Dr. <%=objRS("ReferrerLName")%>
						<br>
						<br>Thank you for your referral/inquiry to the University of Washington Medical Center (UWMC) Lung Transplant Program. We will evaluate your patient's record, and be in contact with your office if we need any further information.
						<br>
										
	  					<br>Please feel free to contact the Lung Transplant Team at 206-598-5277 if you have any question or concerns.
						<br>
						<br>Sincerely, 
						<br>
						<br>
						<br>
						<br>Lung Transplant Team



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
