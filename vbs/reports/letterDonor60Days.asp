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



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterDonated"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
						<br>
						<br>
						<br>
						<br>
					<%If objRS("Organ")="Kidney" then%>
						<%=Date%>
						<br>


						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>All of us at the University of Washington Medical Center would like to enthusiastically thank you for your gift of life, a kidney donation.
						<%=objRS("RecipientFN")&" "& objRS("RecipientLN")%>now has a much greater opportunity for a full, active and productive life.
						<br>
						<br>For your future care, we recommend that you return to your primary care physician and be seen at least annually. We advise you to refrain from contact sports like football, which can
						potentially injury the kidney. Drink at least 2 liters of fluid per day. We recommend a prudent diet unless your physician specifically has special recommendations for proteins, salt and fat
						intake that he/she feels is best for you.
						<br>
						<br>We would like to remind you that your blood pressure must be checked at least annually, if not more frequently. If you notice that your blood pressure is over 130
						to 140 (systolic or top number)/85 to 90 (diastolic or bottom number), we ask that you see your physician as soon as possible. We would like you to maintain your blood pressure
						 below 130 over 80.
						<br>
						<br>Laboratory testing should also be performed on an annual basis. You should have blood tests obtained for serum creatinine, electrolytes, and urine evaluated for the presence of protein and blood.
						It would also be advisable that a 24-hour urine collection for a creatinine clearance and protein excretion be performed. Please remember that continuing good medical care should allow you to be free
						of kidney problems. However, if something unforetold happens, close follow-up assures rapid diagnosis and treatment.
						<br>
						<br>If any medical issues occur which may be related to your kidney donation surgery, we would encourage you to notify us. We will need a report from your primary care physician and will discuss
						any findings he may have.
						<br>
						<br>The long-term follow-up of all kidney donors has shown no difference in their general health and length of life than that of the general population. You should not have trouble obtaining health
						or other insurance. If you encounter difficulty, please contact your coordinator so that a letter may be sent to the agency in question.
						<br>
						<br>At this point, since your primary care physician is now caring for you this concludes financial coverage of medical services by the Living Donor Program.
						Please send any remaining bills from your medical evaluation or hospital stay to:
						<br>
						<br><center> Living Donor Program - Box 356174
						<br>University of Washington Medical Center
						<br>1959 NE Pacific Street
						<br>Seattle, WA 98195-6174</center>
						<br>
						<br>In order to improve our living donor program and to make living donation as safe and stress free as possible, we would very much appreciate your completion of the enclosed survey. A business
						reply envelope, which reqires no postage from you, is enclosed for your convenience.
						<br>
						<br>If you have any questions at all, please do not hesitate to contact our Living Donor Transplant coordinator, Kami Sneddon, RN at 206-598-8134.
						<br>
						<br>We wholeheartedly thank you again for your time, energy and gift of life.
						<br>
						<br>Sincerely yours,
						<br>
						<br>
						<br>
						<br>Transplant Team
						<br>University of Washington Medical Center
						<br>
						<br>
						<br>Enclosure


				<%	End If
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
