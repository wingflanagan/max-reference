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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						
						<center><b><font size = +2>**ACTION REQUESTED - COMPLETE UWMC ONLINE SUPPLIER REGISTRATION FORM. PLEASE DO NOT BILL PATIENT**</font></b></center>
						<p><%=Monthname(Month(Request.Form("txtLetterDate")))&" "&Day(Request.Form("txtLetterDate"))&", "&Year(Request.Form("txtLetterDate"))%>
						<br />
						<br>Dear Health Care Provider:
						<br>
						<br>The University of Washington Medical Center guarantees payment based on the Medicare fee schedule for <b><%=Request.Form("txtTest")%></b> in regards to patient <b><%=objRS("FirstName")&" "& objRS("LastName")&" DOB "&objRS("DOB")%></b>. 
						This pre-approved test is part of this patient's medical screening as a potential Living <%=objRS("Organ") %> Donor. Testing is requested by <b><%=Request.Form("txtAttending")%>.</b>
						<br>
						<br>This payment authorization is for <%=Request.Form("txtTest")%> ONLY. The requisitions are attached.
						<br>
						<br>To facilitate prompt payment of these pre-approved services, you must complete the University of Washington Medical Center Online Supplier Registration Form (<u>https://f2.washington.edu/fm/ps/info-for-suppliers/registration-form</u>).
						<br />
						<br>Please use <u><b>ICD 10 Code Z52.4</b></u> when completing the HCFA form.
						<br />
						<br>In addition, please mail your facility's itemized HCFA form for processing to:
						<br>
						<dl><dd>
						<br>Living Donor Program, Box 356174
						<br>University of Washington Medical Center
						<br>1959 NE Pacific Street
						<br>Seattle, WA 98195
						<br>Fax 206-598-8416
						</dd></dl>
						<p>
						Medical claims for these pre-approved services <b>SHOULD NOT</b> be submitted to this patient's private health insurance carrier.
						Payment for these services is the responsibility of the Living Donor Program at the University of Washington Medical Center. 
						The charges will be adjusted to the Medicare Fee Schedule as part of the End-Stage Renal Disease (ESRD) CMS Guidelines.
						<br />
						<br />If you have further questions, please email Melissa Foo at <u>msfoo21@uw.edu</u>, Monday through Friday from 8:00AM to 2:00PM (PST).
						<br>
						<br>Thank you for your assistance.
						<br />
						<br />
						
						<br />Kidney Transplant Care & Service Line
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
