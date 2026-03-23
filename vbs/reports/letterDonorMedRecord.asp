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
						<br>We are writing to follow up regarding your interest in living kidney donation. As requested during your initial phone screening, we have not yet received 
						your medical records from your physician. If you are still interested in kidney donation, we would like to offer you an appointment with our physician to discuss 
						your current health status and if it impacts kidney donation. Please contact Priscilla Estrada at 206-598-8197 to schedule this clinic appointment.
                           <br /> 
						<br />If you do not wish to have an appointment at this time but are still interested in proceeding, please provide a copy of your medical records from your 
						primary care physician for our review. These records can be faxed to the Living Donor Program at 206-598-8416. 
						
						
						<br>
						<br>If you do not wish to proceed with donation process, you do not need to respond. Your inquiry will be closed after one week of this letter.
						<br />
						<br>If you have any questions, please contact us at 206-598-3627. 
						<br>
						<br>
						
						<br>Sincerely,
						<br>
						<br>
						<br>
					
						<br>The Living Donor Program
						<br>University of Washington Medical Center 
						<br>Box 356174
						<br />1959 NE Pacific Street
						<br />Seattle, WA 98195
						<br />206-598-3627
						<br />206-598-8416 - Fax 

						
						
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
