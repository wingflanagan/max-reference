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
' * Step1: Display the letter for interested Donor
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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<hr>
						<p>
						<br>
						<br>
					<%If objRS("Organ")="Kidney" then%>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>On behalf of the University of Washington Transplant Team, we would like to thank you very much for being a living kidney donor, which
						is really a gift of life. Please see the attached test result. These results have been reviewed by the transplant physicians. 
						<br /><br />
						<%If Request.Form("Action") = "Update" Then%>
						<%If Len(Request.Form("txtAppointBox"))>0 then response.Write""&Replace(Request.Form("txtAppointBox"),vbCrLf,"<BR>")%>
						<%else%>
						<form action="LetterDonorTestResult.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" >
							<input type="hidden" name="txtRefID" value=<%=Request.Form("txtRefID")%> >
							<textarea rows=7 cols=80 name="txtAppointBox">Your lab results are what we would be expecting based on maximum post-donation compensation of your remaining kidney. Your urinalysis is within normal limits, with no blood or protein. It has been two years since donation and this is the end of standard living kidney donor follow up. We remain a resource and a point of contact for kidney donation. Please do not hesitate to contact us for questions or concerns related to kidney health and donation.
							</textarea>	
						<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						
						<br>
						<br>Once again, thank you very much for becoming a living kidney donor. Please call 206-598-8134 Kami Sneddon RN, Transplant Coordinator if you have additional questions.
						<br>
						<br>Sincerely yours,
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
