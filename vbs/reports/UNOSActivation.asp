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
					Dim objRS4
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


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  ReferralID, Organ  from Workup where ReferralID=" &Request.Form("txtRefID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the Activation report of a Liver Recipient
' *******************************************************************************************************
		If objRS4("Organ")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSLActivation"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Candidate UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%'objRS.Movefirst
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>

						<tr><br>Unacceptable Antigens</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From UnacceptableAg Where ReferralID="&Request.Form("txtRefID")&"  order by AntigenType, AgValue" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr>None reported</tr>
						<%End If%>
						<%Do While Not objRS1.EOF%>
						<tr><%=objRS1("AntigenType")&": "&objRS1("AgValue")%></tr>

						<%objRS1.MoveNext

						Loop%>

						</table>
					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
				<%	End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the Activation report of a selected Kidney Recipient
' *******************************************************************************************************
		ElseIf objRS4("Organ")="Kidney" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKActivation"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Candidate UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%'objRS.Movefirst
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>
						<tr><br>Unacceptable Antigens</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From UnacceptableAg Where ReferralID="&Request.Form("txtRefID")&"  order by AntigenType, AgValue" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr>None reported</tr>
						<%End If%>
						<%Do While Not objRS1.EOF%>
						<tr><%=objRS1("AntigenType")&": "&objRS1("AgValue")%></tr>

						<%objRS1.MoveNext

						Loop%>

						</table>
					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

				<%	End If
				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step3: Display the Activation report of a selected Pancreas Recipient
' *******************************************************************************************************
				ElseIf objRS4("Organ")="Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPActivation"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Candidate UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%'objRS.Movefirst
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>
						<tr><br>Unacceptable Antigens</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From UnacceptableAg Where ReferralID="&Request.Form("txtRefID")&"  order by AntigenType, AgValue" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr>None reported</tr>
						<%End If%>
						<%Do While Not objRS1.EOF%>
						<tr><%=objRS1("AntigenType")&": "&objRS1("AgValue")%></tr>

						<%objRS1.MoveNext

						Loop%>

						</table>
					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

				<%	End If
				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step3: Display the Activation report of a selected Kidney and Pancreas Recipient
' *******************************************************************************************************
				ElseIf objRS4("Organ")="Kidney&Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKPActivation"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney&Pancreas Candidate UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%'objRS.Movefirst
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>
						<tr><br>Unacceptable Antigens</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From UnacceptableAg Where ReferralID="&Request.Form("txtRefID")&"  order by AntigenType, AgValue" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr>None reported</tr>
						<%End If%>
						<%Do While Not objRS1.EOF%>
						<tr><%=objRS1("AntigenType")&": "&objRS1("AgValue")%></tr>

						<%objRS1.MoveNext

						Loop%>

						</table>
					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

				<%End If

					'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Note NO ISLET CELLS INFO SHOWN YET
' *******************************************************************************************************

		End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
