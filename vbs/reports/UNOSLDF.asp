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
					Dim objRS4
					Dim objRS1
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


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  VisitDate, VisitID, Program from FUVisits where VisitID=" &Request.Form("txtVisitID")&" ", Oconn, 1, 3


' *******************************************************************************************************
' * Step2: Display the LRD report of a selected Kidney Donor
' *******************************************************************************************************
		If objRS4("Program")="Donor" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKLDF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Living Donor Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
					<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=0 to 48%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Indication, AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>'"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>DateReadmission:</td>
							<td> &nbsp;</td></tr>
						<tr><td>ReasonReadmission:</td>
							<td>&nbsp;</td></tr>
						<%Else%>
							<tr><td>DateReadmission:</td>
							<td><%=objRS1("AdmitDate")%></td></tr>
							<tr><td>ReasonReadmission:</td>
							<td><%=objRS1("Indication")%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=49 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>




				</table>
				<%End If%>

				<%
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


		End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
