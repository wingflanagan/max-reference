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
						<br>As part of your medical evaluation, you will need to have a PPD (purified protein derivative) screening test for tuberculosis. Tuberculosis screening consists of applying
						a PPD skin test and reading the result within 48-72 hours.
						<br>
						<br>If you have had a PPD screening within the last 6 months, please fax a copy of the written screening test results to my attention at (206)598-8416.
						<br>
						<br><b>Williams County Health Department offers tuberculosis screening by appointment. The office is located at 507 University Ave. in Willistown. The suggested
						donation is $6.00. For more information on arranging your screening, please call 701-577-3763.</b>
						<br>
						<br>If possible, please have an itemized bill using ICD-9 code, V70.8 - examination of potential organ donor sent for payment to:
						<br><center> Living Donor Program - Box 356174
						<br>University of Washington Medical Center
						<br>1959 NE Pacific Street
						<br>Seattle, WA 98195-6174</center>

						<br>If you are required to pay for this test, please get a receipt. Mail the receipt along with the enclosed form signed by you in the business reply envelope provided.
						Paperwork requesting reimbursement to you will be submitted. It takes about 6 to 8 weeks for reimbursement and it will be mailed to your home address.
						<br>
						<br>If you have any questions, please call me at 1(800)669-8962 on Monday through Friday from 8:00a.m. to 2:00p.m.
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
