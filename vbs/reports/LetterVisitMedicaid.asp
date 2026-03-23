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
					Dim objUser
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
					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployFName, EmployLName, Prefixe, Fax, Phone, Title  FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					

						Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from qSummary Where PatientID =" & Request.QueryString("ID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, oConn,1 , 3

					If not objRS.EOF then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=Date%>
						<br>
						<br>
						<br>
						<br>Re: Medical Necessity for travel to University of Washington Medical Center
						<br>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>
						<br>We are writing on behalf of <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("FirstName")&" "& objRS("LastName")%> and <%If objRS("Gender")="M" then Response.write "his " else Response.Write "her "%>necessity to make travel arrangement to our transplant center.
						<br>
						<br>It is the care expectation of any patient transplanted with the University of Washington Liver Transplant Program, for the patient to return to our transplant center annually.
						<br>
						<br >Patient and graft survival are an important part of the process.  Since there are no other liver transplant programs in the patient's local area, <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%> must return to our center for <%If objRS("Gender")="M" then Response.write "his " else Response.Write "her "%> 1 year followup and then annually. The University of Washington Transplant Hepatologists follow their patients very closely.
						<br>
						<br >Life time Immunosuppression is required for the survival of the patient. As part of the clinical evaluation, decisions are made by the physician that impacts the patient's future outcome.
						<br>
						
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objUser("EmployFname")&" "&objUser("EmployLname")%>, <%=objUser("Prefixe")%>
                        <br><%=objUser("Title")%>
                        <br>Liver Care and Transplantation
                        <br>University of Washington Medical Center
                        <br>1959 NE Pacific Street, Box 356175
                        <br>Seattle, WA 98195
                        <br>VM: <%=objUser("Phone")%>
                        <br>Fax: <%=objUser("Fax")%>
                        <br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
						


				<%	End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objUSER.Close
					Set objUSER = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
