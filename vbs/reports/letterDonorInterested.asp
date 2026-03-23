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
' * Step1: Display the letter for interested donor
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
					If Len(Request.Form("txtRefID"))>0 then
					objParm.Value = Request.Form("txtRefID")
					else
					objParm.Value = Request.QueryString("Referral")
					End If


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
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
						<br>Thank you for your interest in a living kidney donation. Please find enclosed our information packet. Inside your packet, you will find a demographic form and health questionnaire.
						<br>
						<br>These forms need to be completed and returned in the enclosed business reply envelope. Or, if you received this via email, you may fax the completed forms to <b>(206) 598-8416</b> or mail them to the address at the end of the letter. You can also bring these items to your clinic visit.
						<br>
						<br>For the initial medical evaluation, we request the following information. If you don't have all of these items at the time of your clinic visit, this will not delay your evaluation:
						<ul>
						<li>If you have had a physical within the last 12 months, your primary care physician's office can fax the report and lab results to Living Donor Program at (206) 598-8416.</li>
						<li>Documentation of three blood pressure over a 1.5 to 2-week period. Manual blood pressures are needed, no machine readings please. Your physician, the employee health office at your work or some local fire departments, can document blood pressures. The documentation should include the date, blood pressure reading and signature of the person doing the reading. A form has been included in your packet for your convenience.</li>
						<li>Documentation of blood type is needed for screening as a donor. If you have previously donated blood, your local blood bank should have your blood type on record. If you have been in the military or had a child, your blood type may be on file. If not, you may contact us about having your blood typed to see if you are a match for the person you would like to donate to. You can also wait to have this done at the time you are seen here for evaluation, however the results may show you are not a correct match. If you are not a match, participation in the donor exchange program can be discussed with you.</li>
						</ul>
						<p>
						<b>Initial evaluation includes a clinic visit.</b> Your clinic visit is scheduled for:
						<br><b><%=FormatDateTime(objRS("DonorAppointDate"),1)%></b>
						<br>Please bring items to your clinic visit if not already submitted.
						<br>
						
						<br>Your evaluation will be performed by a Physician, and an Independent Donor Team Advocate. The living donor process and testing will be discussed in the clinic visit. Please have a list of questions prepared for the team.
						<br>
						<br>After your clinic visit, you will have a blood draw and have urine testing. This will be explained to you in clinic by a nurse transplant coordinator.
						<br>
						<br><b>The Living Donor Program will cover the cost of medical services related to your evaluation to be a kidney donor. Please use the enclosed billing card to identify yourself as a living donor candidate at each check-in. You can return the card at the completion of all your appointments.</b>
						<br>
						<br>If you have any additional questions, please contact me at (206) 598-8197 Monday through Friday, or you may contact Living Donor Program nurse coordinator, Kami Sneddon RN, CCTC, Transplant Coordinator at (206) 598-8134.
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
						
						
				<%
		End If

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
