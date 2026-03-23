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
					objCmd3.CommandText = "LetterDonor"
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
						<br>At this time, you are ready to do the two 24-hour creatinine clearance with protein tests. These tests are done to indicate how well your kidneys are functioning.
						The lab requests, test instructions, and billing information for both tests are enclosed.
						<br>
						<br>Please review the instruction carefully. It is extremely important to drink plenty of fluids both before and during these tests. Also, if your urine specimen is left
						unrefrigerated for long periods of time, the lab may not be able to do the creatinine clearance test.
						<br>
						<br>Please use the lab request packet marked test #1 for your first creatinine clearance with protein test. An urinalysis is also done with test #1. This is done with a small
						urine sample that you will be requested to do at the lab. You then will have to wait one week before doing your 2nd test. Please use the lab request packet marked #2 for that test.
						<br>
						<br>You will have blood drawn both times you take in your 24-hour urine collection. This blood draw is required for the creatinine clearance and protein test.
						<br>
						<br>Please contact your family physician or local clinic before you start these tests. They will be able to assist you in locating a lab in the area to take your urine collections for
						processing.
						<br>
						<br>If you have changed your mind about continuing with the living kidney donation evaluation, I would also appreciate hearing from you so that your chart may be closed.
						<br>
						<br>If you have any questions, I can be reached at 1(800)669-8962 Monday through Friday from 8:00a.m. to 2:00p.m.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Dixie Lee Zappala, CMA
						<br>Program Coordinator
						<br>Living Donor Program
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
