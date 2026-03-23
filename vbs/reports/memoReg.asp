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
					If Len(Request.Form("txtRefID"))>0 then
					objParm.Value = Request.Form("txtRefID")
					else
					objParm.Value = Request.QueryString("Referral")
					End If

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						<p>
						<br>
						<br>
						<br>
						<br>
					<%If objRS("Organ")="Kidney" then%>
						<br>
						<table>
						
						<tr>
						<td width="30%"><font size=+1><b>To:</b></td>
						<td width="70%"><font size=+1>UWMC Patient Registration, fax 8-2096
						<br><b>Attn: Lashawntae Younger, # 8-2629</b></td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
						<td><font size=+1><b>From:</b></td>
						<td><font size=+1>Priscilla Estrada, Program Coordinator
						<br>Living Donor Program
						<br>206-598-8197</td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
						<td><font size=+1><b>Date:</b></td>
						<td><font size=+1><%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
						<td><font size=+1><b>Re:</b></td>
						<td><font size=+1>Potential living donor registration</td>
						</tr>
						</table>
						
						<hr>
						<p>
						<br><b><%=objRS("FirstName")&" "& objRS("LastName")&" U# "&objRS("HospitalNum")%></b>
						is undergoing medical screening as a potential living kidney donor for <b><%=objRS("RecipientFName")&" "& objRS("RecipientLName")&" U# "&objRS("RecipientU")%></b>.
						Please register <%=objRS("FirstName")&" "& objRS("LastName")&" U# "&objRS("HospitalNum")%> as <b>(C01) Special account/generic unlisted/University of Washington
						Living Donor Program.</b> The effective date of coverage is <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>.
						<br>
						<br>
						<br><b>ALL OUTPATIENT PATIENT BILLS WILL BE SENT TO:</b>
						<br>
						<br>Living Donor Program
						<br>c/o Kami Sneddon RN
						<br>UWMC Box 356174
						<br>Seattle, WA 98195
						<br>
						<br>
						<br><b>THANK YOU</b>
				<%Else%>
						<br>
						<table>
						
						<tr>
						<td width="30%"><font size=+1><b>To:</b></td>
						<td width="70%"><font size=+1>UWMC Patient Registration, fax 8-2096
						<br><b>Attn: Lashawntae Younger, # 8-2629</b></td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
						<td><font size=+1><b>From:</b></td>
						<td><font size=+1>Karisa Gibbons, Program Assistant
						<br>Living Donor Program
						<br>206-598-4920</td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
						<td><font size=+1><b>Date:</b></td>
						<td><font size=+1><%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
						<td><font size=+1><b>Re:</b></td>
						<td><font size=+1>Potential living donor registration</td>
						</tr>
						</table>
						
						<hr>
						<p>
						<br><b><%=objRS("FirstName")&" "& objRS("LastName")&" U# "&objRS("HospitalNum")%></b>
						is undergoing medical screening as a potential living liver donor for <b><%=objRS("RecipientFName")&" "& objRS("RecipientLName")&" U# "&objRS("RecipientU")%></b>.
						Please register <%=objRS("FirstName")&" "& objRS("LastName")&" U# "&objRS("HospitalNum")%> as <b>(C01) Special account/generic unlisted/University of Washington
						Living Donor Program.</b> The effective date of coverage is <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>.
						<br>
						<br>
						<br><b>ALL OUTPATIENT PATIENT BILLS WILL BE SENT TO:</b>
						<br>
						<br>Living Donor Program
						<br>c/o Jennifer Boyer RN
						<br>UWMC Box 356175
						<br>Seattle, WA 98195
						<br>
						<br>
						<br><b>THANK YOU</b>		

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
