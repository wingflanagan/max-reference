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
					<%If objRS("Organ")="Liver" then%>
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
						<br><b><%=objRS("FirstName")&" "& objRS("LastName")&" DOB "&objRS("DOB")&" U# "&objRS("HospitalNum")%></b>
						will be undergoing medical screening as a potential living liver donor for patient at Seattle Children's Hospital.
						The effective date of coverage is <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>.
						<br>
						<br>Please register as:
						<br>
						<br>
						<br>Primary Payor: CHILDRENS - TRANSPLANT SERVICES COMMERCIAL INSURANCE (C01)
						<br>Subscriber: 
						<br>Group Name: CHILDREN'S HOSPITAL
						<br>Plan: 0 CHILDRENS - TRANSPLANT SERVICES
						<br>Effective: <%=Date%> thru present
						<br>
						<br><b><u>BILLING ADDRESS</u></b>
						<br>Attn: Transplant Specialist
						<br>Seattle Children's Hospital
						<br>4800 Sandpoint Way NE, W7800
						<br>Seattle, WA 98105-0371
						<br>(206)729-3068
						<br>
						<br>If there are any problems or questions, please call me at ext. 86658. Thank you for your assistance.

					<%Else %>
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
						<br><b><%=objRS("FirstName")&" "& objRS("LastName")&" DOB "&objRS("DOB")&" U# "&objRS("HospitalNum")%></b>
						will be undergoing medical screening as a potential living kidney donor for patient at Seattle Children's Hospital.
						The effective date of coverage is <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>.
						<br>
						<br>Please register as:
						<br>
						<br>
						<br>Primary Payor: CHILDRENS - TRANSPLANT SERVICES COMMERCIAL INSURANCE (C01)
						<br>Subscriber: 
						<br>Group Name: CHILDREN'S HOSPITAL
						<br>Plan: 0 CHILDRENS - TRANSPLANT SERVICES
						<br>Effective: <%=Date%> thru present
						<br>
						<br><b><u>BILLING ADDRESS</u></b>
						<br>Attn: Transplant Specialist
						<br>Seattle Children's Hospital
						<br>4800 Sandpoint Way NE, W7800
						<br>Seattle, WA 98105-0371
						<br>(206)729-3068
						<br>
						<br>If there are any problems or questions, please call me at ext. 88134. Thank you for your assistance.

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
