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
					Dim objRS2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					dim objCmd1
					Dim objParm
					Dim objParm1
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
					objCmd3.CommandText = "LetterPatientCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConference"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")



					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
			
				
						<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if  objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>It is recommended by the University of Washington kidney transplant medical team that you undergo a chemical dependency evaluation as a part of your kidney transplant evaluation.
                        <br>
                        <br>We are requesting that you obtain a thorough chemical dependency evaluation at a state-certified Chemical Dependency treatment center in your community. Please take this letter with you to the appointment, so that the provider can see the following instructions:
                        <br>
                        <br><b>This evaluation should include a thorough substance use history, the results of any diagnostic testing (i.e. MAST, SASSI, or such similar instruments) and a narrative outline of the patient's ASAM Patient Placement Criteria; Dimensions 1 through 6. If treatment is recommended, the documentation should also include a Treatment Plan and/or Intake Summary, and subsequent Monthly Status Reports. Any Transfer or Discharge Summaries should also be released when applicable, as well as any toxicology screening results. </b>
                        <br>
                        <br>Please sign the attached <i>Release of Information</i> form and bring it to the chemical dependency evaluation appointment. This will allow the treatment center to send the requested documentation and communicate with your transplant team by telephone, fax, or mail, as appropriate. You will be expected to maintain compliance with any treatment recommendations.
                        <br>
                        <br>We suggest that you contact your local primary care provider to assist in locating a chemical dependency treatment center in your community, where this evaluation can take place. For those living in the state of Washington, the following link may be helpful in locating a center:<u>www.dshs.wa.gov/dbhr/daDirectory.shtml</u>

                        <br>
                        <br>For patients living outside of the state of Washington, you may utilize the National Directory of Drug and Alcohol Abuse Treatment Programs to find a center. You may use the following link:<u>www.samhsa.gov</u>
                        <br>
                        <br>Please contact your Transplant Nurse Coordinator <%=objRS("EmployFname")&" "&objRS("EmployLname")%>, RN at <%=objRS("Phone")%>, if you have any questions regarding this request. If you have questions regarding insurance coverage for this service, please contact your insurance company.
                        <br>
                        <br>Thank you for your cooperation with this important component of your kidney transplant evaluation
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><b>Transplant Team 
						<br>UWMC Kidney/Pancreas Transplant Services</b>
							
					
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
