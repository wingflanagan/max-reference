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
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objCmd
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim objParm1
					Dim objParm2
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function msgStr(str,lf)
						If Len(str) > 0 Then msgStr = Replace(Replace(Replace(Replace(Replace(Replace(str,"&gt;",">"),"&lt;","<"),"&quot;","''"),"&"," and "),"#","Number "),vbcrlf,lf)
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qInsuranceForm"
					objCmd.CommandType = adCmdStoredProc

					objParm1.Name = "inID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("inID")
					objCmd.Parameters.Append objParm1


					Set objRS = objCmd.Execute

					'Set required variables
					adCmdText = 1

					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select* from InsuranceVisit where (InsID =" & objRS("InsID")&")", oConn, 1, 3

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from InsuranceTx where (InsID =" & objRS("InsID")&")", oConn, 1, 3

					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from InsuranceOther where (InsID =" & objRS("InsID")&")", oConn, 1, 3


					If not objRS.EOF then%>
						</p>
						<table width="100%" ID="Table3">
						<tr>
						<td><font size=-1><b>Patient Label:</b></font></td>
						<td align=right><font size=-1><b>University of Washington Medical Center</b></font></td></tr>
						<tr>
						<td>		</td>
						<td align=right><img src="UWS04.jpg"></td>
						</tr>

						</table>

						<hr>
						<center>
						<font face="Arial Black" size=+1>Patient Financial Acknowledgement
						<br>UW Medicine Transplant Services
						</font>
						</center>
						<hr>
						<p>
						<br>Information current as of: <%=Date%>
						<br>
						<br>Patient: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>U#: <%=objRS("HospitalNum")%>
						<br>Employment Status: <%=objRS("EmploymentStatus")%>
						<br>
						<br>
						<%if objRS("OrderNum")=1 then%>
						<!-- #include file="insDisplayForm.inc" -->
						<%elseif objRS("OrderNum")=2 then%>
						<!-- #include file="insDisplayForm2.inc" -->
						<%elseif objRS("OrderNum")=3 then%>
						<!-- #include file="insDisplayForm3.inc" -->
						<%elseif objRS("OrderNum")=4 then%>
						<!-- #include file="insDisplayForm4.inc" -->
						<%End If%>
						<br>
						<br>
						<br>

						<p>
						I have received this financial information from the transplant team's financial counselor. I have read the information and been able to ask questions to clarify my insurance benefits for transplant services.
						I understand the information that has been given to me. I am also being provided with the pamphlet, Money Matters, which contains a list of definitions for the insurance terms used in this document.
						<br>
						<br><br>
						<br><br>
						<table width="100%" ID="Table1">
						<tr><td ><hr></td>
							<td ><hr></td>
							<td></td>
							<td ><hr></td>
							<td ><hr></td>
							</tr>
						<tr><td width="30%" ><font size=-1>UW Medicine Patient Signature</font></td>
							<td width="10%" align=left><font size=-1>Date</font></td>
							<td width="20%" ></td>
							<td width="30%" ><font size=-1>UW Medicine Transplant Team Member</font></td>
							<td width="10%" align=left><font size=-1>Date</font></td>
							</tr>
						</table>

						<br>
						<br>
						<table width="100%" ID="Table2">
						<tr><td ><hr></td>
							<td ><hr></td>
							<td></td>
							<td ><hr></td>
							<td ><hr></td>
							</tr>
						<tr><td width="30%" ><font size=-1>Family/Care Support Signature</font></td>
							<td width="10%" align=left><font size=-1>Date</font></td>
							<td width="20%" ></td>
							<td width="30%" ><font size=-1>UW Medicine Transplant Team Member</font></td>
							<td width="10%" align=left><font size=-1>Date</font></td>
							</tr>
						</table>
				<%	End If

				'Close and dereference database objects

					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing


					objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objCmd = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
