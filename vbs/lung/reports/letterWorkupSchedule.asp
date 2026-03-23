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
						<table ID="Table1">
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
						<tr><td><%=FormatDateTime(Date,1)%></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175<br>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td>
						</tr>
						</table>

						<br><%=objRS("LocalFName")&" "& objRS("LocalLName")&", MD"%>
						<br>Fax <%=objRS("LocalFax")%>
						<br>
						<br>
						<br>RE: <%=objRS("FirstName")&" "&objRS("LastName")%>
						<br><%=objRS("DOB")%>
						<br>
						<br>
						<br>
						<br>Dear Dr. <%=objRS("LocalLName")%>
						<br>
						<br>Thank you for your referral to the University of Washington Lung Transplant Program. <%=objRS("FirstName")&" "&objRS("LastName")%>  has been seen in consultation for lung transplant ,
						and the Lung Transplant Team has determined that your patient should undergo evaluation for transplant. <%If objRS("Gender")="F" then response.Write "Ms. " else if objRS("Gender")="M" then response.Write "Mr. "%><%=objRS("LastName")%> has requested that as
						many studies as possible be completed locally, and we are requesting that you please arrange the following studies through your office.
						<br>
						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LungAdditionalStudies where LocationLocal=1 and StudyNeeded=1 and ReceivedDate is Null and (ReferralID =" & Request.QueryString("Referral")&") ", Oconn, 1, 3

						Do While Not objRS1.EOF %>
						<%if objRS1("Study")="Other" then%>
						<br><%=objRS1("Other")%>
						<%elseif objRS1("Study")="HepBVaccination" then%>
						<br>HepB Vaccination Series and documentation once demonstrated immunity upon completion of the series
						<%Else%>
						<br><%=objRS1("Study")%>
						<%End If%>
						<%objRS1.MoveNext
						Loop%>

						<%objRS1.Close
						Set objRS1 = Nothing%>
						<br>
						<br>Please have the reports faxed to us as the studies are completed.
						<br>
						<br>Once these studies are received, your patient will then be scheduled for appointments at the University of Washington, where the remainder of the transplant evaluation will be
						completed.  This will include visits with the surgeon, social worker, dietitian, attendance at the transplant class, and any other appointments/studies deemed necessary for the full evaluation.
						<br>
						<br>We do appreciate your referral to the University of Washington Lung Transplant Program, and we look forward to working together with you as we consider your patient for transplant.
						If you have any questions or concerns, please do not hesitate to contact us.
						<br>
						<br>
						<br>Sincerely,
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
