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
					Dim objRS3
					Dim objRS2
					Dim objRS1
					Dim adDate
					Dim varchar
					Dim adVarChar
					Dim objParm
					Dim icounter
					Dim PreviousDate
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
					objCmd3.CommandText = "LetterDonor"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					If Len(Request.QueryString("Referral"))>0 then
					objParm.Value = Request.QueryString("Referral")
					Else
					objParm.Value = Request.QueryString("Referral")
					End IF


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					if Request.QueryString("Type")="Healthcare done" then%>
					
					 <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<hr>
						<p>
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
						<br>Thank you for your interest in living kidney donation. Please find enclosed our information packet. This packet provides you and your family with information on both living kidney donation and the University of Washington Medical Center's program.
						<br />
						<br /><u>Prior to beginning the living donor evaluation, we request that you complete the enclosed release of information form and return it in the enclosed envelope so that we can obtain your medical records. </u> Once these records are received, the living donor medical team will review the information, and you will be contacted about the next steps for the living kidney donor evaluation.
						<br />
						<br>If you have any questions, please do not hesitate to contact us. 
						
						<br>
						<br>
						
						<br>Sincerely,
						<br>
						<br>
						<br>
					    <br>Living Donor Program
						<br>University of Washington Medical Center
						<br>1959 NE Pacific Street, Box 356174
						<br>Seattle, WA 98195
						<br />206-598-3627 Living Donor Line
						<br />206-598-8134 Transplant Nurse Coordinator, Kami Sneddon
						<br />206-598-3873 Independent Donor Advocate, Kay Zeiss
						<br />206-598-8416 Fax 		

					<%elseif Request.QueryString("Type")="Need Physical" then%>
					
					 <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<hr>
						<p>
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
						<br>Thank you for your interest in living kidney donation. Please find enclosed our information packet. This packet provides you and your family with information on both living kidney donation and the University of Washington Medical Center's program.
						<br />
						<br />Prior to beginning the living donor evaluation, we request that you complete an updated physical with routine labs with your primary care physician. The physical and routine labs should go through your own health insurance.  Once you have completed the physical, please complete the enclosed release of information form and return in the enclosed envelope so that we may obtain your records.
						<br />
						<br>You will be contacted as soon your records are received and reviewed by the living donor medical team.  If you have any questions, please do not hesitate to contact us. 
						
						<br>
						<br>
						
						<br>Sincerely,
						<br>
						<br>
						<br>
					    <br>Living Donor Program
						<br>University of Washington Medical Center
						<br>1959 NE Pacific Street, Box 356174
						<br>Seattle, WA 98195
						<br />206-598-3627 Living Donor Line
						<br />206-598-8134 Transplant Nurse Coordinator, Kami Sneddon
						<br />206-598-3873 Independent Donor Advocate, Kay Zeiss
						<br />206-598-8416 Fax 		
					<%Else%>
						 <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<hr>
						<p>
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
						<br>Thank you for your interest in living kidney donation. Please find enclosed our information packet. This packet provides you and your family with information on both living kidney donation and the University of Washington Medical Center's program.
						<br />
						<br />Inside your packet, you will find an information brochure, a medical evaluation acknowledgement, a list of Internet Resources, and a living donor evaluation checklist. We have also enclosed an Email Agreement Form. If you would like to communicate by email in the future, please complete this form and return in the enclosed envelope or fax to 206-598-8416.
						<br />
						<br>The living donor team will be reviewing the information that you provided in your telephone intake with Kay Zeiss - Independent Living Donor Advocate. Within one week you will be contacted by letter and/or phone call with a plan for living kidney donor evaluation. 
						<br>
						
						<br>If you have any questions, please do not hesitate to contact us. Thank you again.
						<br>
						<br>
						
						<br>Sincerely,
						<br>
						<br>
						<br>
					    <br>Living Donor Program
						<br>University of Washington Medical Center
						<br>1959 NE Pacific Street, Box 356174
						<br>Seattle, WA 98195
						<br />206-598-3627 Living Donor Line
						<br />206-598-8134 Transplant Nurse Coordinator, Kami Sneddon
						<br />206-598-3873 Independent Donor Advocate, Kay Zeiss
						<br />206-598-8416 Fax 		

					
				<%	End If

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
