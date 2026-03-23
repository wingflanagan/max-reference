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
						<br>On behalf of the University of Washington Transplant Team, we would like to thank you very much for your interest in being a living kidney donor, which
						is really a gift of life. In the process of reviewing your chart, it was decided by the Transplant Team that it would not be in your best interest to donate
						your kidney due to:
						<%If objRS("ReasonMedical") then Response.Write "<br>Medical issues"%>
						<%If objRS("ReasonPsychSo") then Response.Write "<br>Psychosocial issues"%>
						<%If objRS("ReasonFin") then Response.Write "<br>Financial issues"%>
						<%If objRS("ReasonSmoking") then Response.Write "<br>Non compliance smoking Policy"%>
						<%If objRS("ReasonAge") then Response.Write "<br>Aging issues"%>
						<%If objRS("ReasonWeight") then Response.Write "<br>Weight issues"%>
						<%If objRS("ReasonHTN") then Response.Write "<br>High blood pressure"%>
						<%If objRS("ReasonLabs") then Response.Write "<br>Abnormal labs"%>
						<%If objRS("ReasonABO") then Response.Write "<br>Incompatible blood type"%>
						<%If objRS("ReasonXMatch") then Response.Write "<br>Positive cross match"%>
						<%If objRS("ReasonRecUndecided") then Response.Write "<br>Recipient indecision"%>
						<%If objRS("ReasonNS") then Response.Write "<br>Not stated"%>
						<%If Len(objRS("OtherReason"))>0 then Response.Write "<br>"&objRS("OtherReason")%>

						<br>
						<br>Please follow up with your primary care physician for this health situation.
						<br>
						<br>Once again, thank you very much for your intention of becoming an organ donor, which is a great gift of life.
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
