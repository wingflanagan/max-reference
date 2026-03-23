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
					objCmd3.CommandText = "LetterPatient"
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
						<br><hr>
						<p></p>
											
						<%=Date%>
						
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then%>

					<%Else%>
						<br>Because you are on the active Kidney Waiting List, the HLA laboratory monitors your blood for antibodies against potential kidney donors.
						The lab sends you mailer kits for your blood on a monthly basis while you are on the active list.  On _____________, the HLA laboratory received a sample that
						 was unacceptable for testing.  The sample has been discarded for the following reason(s):
						<br>
						<br><input type=checkbox><b>Inadequate sample label.</b>  The sample must be labeled with your first and last  
     							 name.  Paperwork sent with the sample does not qualify as identification for the   
     							 sample.  Additionally, a unique identification number, preferably your social 
     							 security number, must be included either on the sample tube or the paperwork; 
      						names alone are not sufficient to uniquely identify many of our patients.
						<br>
						<br><b><input type=checkbox>No sample draw date.</b> Sample draw date must be identified either on the sample 
      						or the paperwork.  
						<br>
						<br><b><input type=checkbox>Sample too old.</b> Samples must be received within 9 days after the draw date.
						<br>
						<br><b><input type=checkbox>Other</b> __________________________________________________________ .
						<br>
						<br>
						<br>We realize that you are probably being drawn for these samples at a dialysis
						 center or doctor's office.  We need your help to insure that your next sample is acceptable for testing.  
						Please take this letter with you along with your next sample kit so that your health care 
						provider can review the above information.  We have also sent a letter to the place where you were drawn 
						to make them aware of the unacceptable sample.  Hopefully, together we can improve the acceptability rate 
						of the samples we receive, which will help us to provide the highest quality of Histocompatibility testing for your transplant.
						<br>
						<br>Please feel free to call me, <%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>, <%=objRS("Title")%> 
						at <%=objRS("Phone")%> if you have questions or concerns with these requirements.
						<br>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the UWMC <%=objRS("Phone")%>.
						The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family members understand organ allocation practices and transplantation data. 
						You may also call this number to discuss a problem you may be experiencing with your transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.

						<br>
						
					<%End If%>
						<br>Sincerely,
						<br>
				
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br><%=objRS("Title")%>
						<br>UWMC Transplant Services
					
						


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
