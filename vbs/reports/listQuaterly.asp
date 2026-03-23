<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim strSQL5
					Dim objRS5
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>

<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListQuaterly"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Physician"
		objParm2.Type = adInteger
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("cboProviderID")
		objCmd.Parameters.Append objParm2

		Set objRS = objCmd.Execute

	%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Quaterly Report for Dr. <%=objRS("ReferringMD")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%If not objRS.EOF then	%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>

			<tr>
				<td width="15%"><font size=-2><font face="Arial Black"><%=objRS("PatientName")%></font></td>
				<td width="9%"><font size=-2><%=objRS("PatientType")%></td>
				<td width="8%"><font size=-2>Active Date:</td>
				<td width="8%"><font size=-2><%=objRS("Status")%></td>
				<tD width="6%"><font size=-2>PRA-1</td>
				<td width="10%"><font size=-2>Risk factors:</td>
				<td width="24%"><font size=-2>Date of last contact:__/__/__</td>
				<td width="10%"><font size=-2>Current immunosup.</td>
				<td width="10%"><font size=-2>Comments:</td>
				</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%>years <%=objRS("Gender")%></td>
				<td ><font size=-2><%=objRS("Organ")%></td>
				<td><font size=-2><%=objRS5("StartDate")%></td>
				<td></td>
				<td><font size=-2><%=objRS("PRAClass1")%></td>
				<td rowspan="5"><font size=-2><%If objRS("PsychoRisk")="Yes" then response.write"psychosocial, "%>
								<%If objRS("ExhVAccess")="Yes" then response.write"exh vascular access, "%>
								<%If objRS("ExhPAccess")="Yes" then response.write"exh Peritoneal access, "%>
								<%If objRS("Nephropathy")="Yes" then response.write"nephropathy, "%>
								<%If objRS("Retinopathy")="Yes" then response.write "retinopathy, "%>
								<%If objRS("Blindness")="Yes" then response.write "blindness, "%>
								<%If objRS("Neuropathy")="Yes" then response.write "neuropathy, "%>
								<%If objRS("Amputation")="Yes" then response.write "amputation, "%>
								<%If objRS("Gastroparesis")="Yes" then response.write "gastroparesis, "%>
								<%If objRS("Encephalopathy")="Yes" then response.write "encephalopathy, "%>
								<%If objRS("VaricealBleed2weeks")="Yes" then response.write "variceal bleeding, "%>
								<%If objRS("Ascites")="Yes" then response.write "ascites, "%>
								<%If objRS("BactPeritonitis")="Yes" then response.write "bacterial peritonitis, "%>
								<%If objRS("MarkMusWasting")="Yes" then response.write "marked muscle wasting, "%>
								<%If objRS("PortalVein")="Yes" then response.write "portal vein thrombosis, "%>
								<%If objRS("TIPSS")="Yes" then response.write "TIPSS, "%>
								<%=objRS("OtherFactors")%></td>
				<td><font size=-2><input type=checkbox><%If objRS("Status")="Transplanted" then response.write"graft failure, date:__/__/__" else response.write"hemodialysis"%></td>
				<td><font size=-2><input type=checkbox>CSA/Tac</td>
				<td rowspan="5"><font size=-2><%=objRS("CommComments")%></td>

			</tr>
			<tr><td><font size=-2></td>
				<td ><font size=-2></td>
				<td><font size=-2>Tx date:</td>
				<td></td>
				<td><font size=-2>PRA-2</td>
				<td><font size=-2><%If objRS("Status")="Transplanted" then response.write"cause:_________________"else response.write "<input type=checkbox> CAPD"%></td>
				<td><font size=-2><input type=checkbox>MMF/Aza</td>

			</tr>
			<tr><td><font size=-2></td>
				<td ><font size=-2></td>
				<td><font size=-2><%=objRS("TxDate")%></td>
				<td></td>
				<td><font size=-2><%=objRS("PRAClass2")%></td>
				<td><font size=-2><input type=checkbox><%If objRS("Status")="Transplanted" then response.write"functioning graft: last Cr:__.__" else response.write"other:_________"%></td>
				<td><font size=-2><input type=checkbox>Pred</td>

			</tr>
			<tr><td colspan="4"><font size=-2>Prim. dx:<%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")&""&objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
				<td><font size=-2></td>
				<td><font size=-2><%If objRS("Status")="Transplanted" then response.write"<input type=checkbox>death: date__/__/__"%></td>
				<td><font size=-2><input type=checkbox>Other:_________</td>

			</tr>
			<tr><td colspan="4"><font size=-2>Sec. dx:<%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")&""&objRS("SecDx")&" "& objRS("SecDxSpecify")%></td>
				<td><font size=-2></td>
				<td><font size=-2><%If objRS("Status")="Transplanted" then response.write"cause:_________________"%></td>
				<td><font size=-2></td>

			</tr>
			<tr><td colspan="10"><hr></td></tr>
			<%objRS5.Close
			Set objRS5 = Nothing


			objRS.MoveNext
			Loop%>
			</table>
<%ENd If
'Close and dereference database objects
objRS.Close
Set objRS = Nothing

					Set objCmd = Nothing
					Set objParm2 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
