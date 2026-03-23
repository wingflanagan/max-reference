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
	objRS4.Open "Select DischargeDate, InPatientID, Reason, Program from InPatients where InPatientID=" &Request.Form("txtIPID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the LDR report of a Liver Donor
' *******************************************************************************************************
		If objRS4("Program")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSLLRD"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDInPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Living Donor Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>
						<tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS("TxDate")&"' and LabNum=7 order by LabDate Desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Preop Cr : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Preop Cr : <%=objRS1("LabValue") %></tr>
						<%End If

					'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate='"&objRS4("DischargeDate")&"' and LabNum=7 " , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>At Discharge Cr : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>At Discharge Cr : <%=objRS1("LabValue") %></tr>
						<%End If

					'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<br>Source of Payment
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr>Primary : <font color=Red>Missing</font></tr>
						<%Else%>
						<tr>Primary : <%=objRS1("Type")%></tr>
						<tr>Specify Foreign Government : <%=objRS1("ForeignGvt")%></tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr>Secondary : <font color=Red>Missing</font></tr>
						<%Else%>
						<tr>Secondary : <%=objRS1("Type")%></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing

					%>

				</table>
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the LRD report of a selected Kidney Donor
' *******************************************************************************************************
		ElseIf objRS4("Program")="Kidney/Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKLRD"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDInPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Living Donor Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>
						<%Next%>
						<tr>






				</table>
				<%End If%>

				<%
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
	' *******************************************************************************************************
' * Step3: Display the LRD report of a selected Pancreas Donor
' *******************************************************************************************************

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPLRD"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDInPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Living Donor Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=0 to objRS.Fields.Count-1%>
						<tr>
						<%=objRS.Fields(iCounter).name%> :
						<%=objRS.Fields(iCounter).value %>
						<%If not Len(objRS.Fields(iCounter).value)>0 then response.write "<font color=Red>Missing</font>"%>
						</tr>
						<%Next%>
						<tr>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS("TxDate")&"' and LabNum=7 order by LabDate Desc" , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>Preop Cr : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>Preop Cr : <%=objRS1("LabValue") %></tr>
						<%End If

					'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate='"&objRS4("DischargeDate")&"' and LabNum=7 " , oConn, 1, 3
							If objRS1.EOF then %>
							<tr>At Discharge Cr : <font color=Red>Missing</font></tr>
							<%Else%>
							<tr>At Discharge Cr : <%=objRS1("LabValue") %></tr>
						<%End If

					'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<br>Source of Payment
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr>Primary : <font color=Red>Missing</font></tr>
						<%Else%>
						<tr>Primary : <%=objRS1("Type")%></tr>
						<tr>Specify Foreign Government : <%=objRS1("ForeignGvt")%></tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						</tr>
						<tr>Secondary : <font color=Red>Missing</font></tr>
						<%Else%>
						<tr>Secondary : <%=objRS1("Type")%></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


				</table>
				<%End If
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
