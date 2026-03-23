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
						<p>
						
						<br>
						<p>
						<b><font size = +2>**URGENT. PLEASE DO NOT BILL PATIENT**</font></b>
						<br /><br /><%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br>
						<br>Dear <%=Request.Form("txtLab")%>,
						<br>
						<br>
						<br>Thank you for agreeing to see <b><%=objRS("FirstName")&" "& objRS("LastName")&" DOB "&objRS("DOB")%></b> as a part of their evaluation to be a living kidney donor. Your agreement to perform these evaluation services will
						also be considered agreement to the following terms:
						<ul>
						<li>By agreeing to provide this service, you agree to accept payment for services at the <u>Medicare allowable rate</u> inaccordance with transplant regulatory guidelines, accepting that level of reimbursement as payment in full. </li>
						<li>The patient is not to be billed for <u>any</u> portion of the evaluation services requested by Children's Hospital.</li>
						<li>Charges for the requested evaluation services must be sent to the Billing Address below within one year of the date of service.</li>
						<li>Copies of all clinical results should promptly be sent to the Clinical Address below.</li>
						<li>Only those services specifically identified as part of the evaluation by Children's will be considered the responsibility of Children's Hospital. Any treatment required for a donor resulting from this evaluation will be the responsibility of the potential donor and/or their payer.</li>
						</ul>
						<Table>
						<tr>
						<td width="70%"><b><u>CLINICAL ADDRESS</u></b></td>
						<td width="30%"><b><u>BILLING ADDRESS</u></b></td>
						</tr>
						<tr>
						<td>Attn: Living Kidney Donor Program</td>
						<td>Attn: Transplant Specialist</td>
						</tr>
						<tr>
						<td>University of Washington Medical Center</td>
						<td>Seattle Children's Hospital</td>
						</tr>
						<tr>
						<td>1959 NE Pacific Street</td>
						<td>4800 Sandpoint Way NE, MB9.420</td>
						</tr>
						<tr>
						<td>Box 356174, Seattle, WA 98195</td>
						<td>Seattle, WA 98105-0371</td>
						</tr>
						<tr>
						<td>Fax (206) 598-8416</td>
						<td></td>
						</tr>
						</Table>
						
						<p>
						<br>Please feel free to call me if you have any questions at: (206) 987-1800.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Transplant Specialist
						<br>Children's Hospital and Regional Medical Center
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
