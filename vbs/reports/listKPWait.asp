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
					Dim adDate
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim adText
					Dim objRS4
					Dim VarStatus
					Dim strSQL5
					Dim objRS5
					Dim objCmd
					Dim YearCounter
					Dim PersonCounter
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim oRSBW4
					Dim sqltextBW4
					Dim oRSBW6
					Dim sqltextBW6
					Dim objParm1
					Dim ObjRS
					Dim Counter
					Dim LastYear
					Dim VarABO

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>
	<br><center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Kidney and Pancreas Waiting List as of <%=Date%> </font></center>
						<br>
						<br>

		<%
' *******************************************************************************************************
' * Step1: Display the Kidney and Pancreas patients
' *******************************************************************************************************

		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitKP"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "WhatOrgan"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Kidney&Pancreas"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
			VarABO = "None"
			VarStatus = ""%>
			<center><font size=+1>Kidney and Pancreas</font></center>

			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%If not objRS("ABO")=VarABO Then response.write "<font size=+1 ><b>Blood Type "&objRS("ABO")&"</b></font>"%></td>
			</tr>
			<tr></tr>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%'If not objRS("UNOSStatus")=VarStatus or not objRS("ABO")=VarABO Then response.write objRS("UNOSStatus")%>
									<%=objRS("UNOSStatus")%></td>
			</tr>
			<tr>
				<td width="20%"><font size=-2><font face="Arial Black"><%=objRS("PatientName")%></font></td>
				<td width="10%"><font size=-2>Blood type <%=objRS("ABO")%></td>
				<td width="4%"><font size=-2>CMVAb</td>
				<td width="4%"><font size=-2><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
				<td width="8%"><font size=-2>CPRA:</td>
				<td width="10%"><font size=-2>Prior Tx:</td>
				<tD width="14%"><font size=-2>HLA-current</td>
				<td width="10%"><font size=-2><%=objRS("RefName")%></td>
				<td width="10%"><font size=-2>Wt: <b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></b></td>
				<td rowspan="3"><font size=-2><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%></td>
				<td><font size=-2></td>
				<td><font size=-2>HBsAb</td>
				<td><font size=-2><%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
				<td><font size=-2><b><%=objRS("CPRA")%></b></td>
				<td><font size=-2><b><%=objRS("PreviousTx")%></b></td>
				<td><font size=-2><b><%=objRS("HLAA1")&","&objRS("HLAA2")&"/"&objRS("HLAB1")&","&objRS("HLAB2")&"/"&objRS("HLADR1")&","&objRS("HLADR2")%></b></td>
				<tD></td>
				<tD></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("HospitalNum")%></td>
				<td><font size=-2>Active Date:</td>
				<td><font size=-2>HBsAg</td>
				<td><font size=-2><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>

				<td><font size=-2></td>
				<td></td>
				<tD ><font size=-2>BW4 <%=objRS("HLABW4")%>
					BW6 <%=objRS("HLABW6")%></td>
				<td colspan="2"><font size=-2><%=objRS("DialysisType")%><%if objRS("DialysisCenter")<>"No Dialysis" then response.write " (since "&objRS("FirstDialysis")&")" %></td>

			</tr>
			<tr>
				<td><font size=-2><%=objRS("City")%>, <%=objRS("State")%></td>
				<td><font size=-2><b><%=objRS5("StartDate")%></b></td>
				<td><font size=-2>HBcAb</td>
				<td><font size=-2><%If objRS("HBcAb")="Positive" then response.write"+"%>
						<%If objRS("HBcAb")="Negative" then response.write"-"%></td>

				<td><font size=-2></td>
				<td></td>
				<td><font size=-2>HLA-previous</td>
				<td colspan="2"><font size=-2><%=objRS("DialysisCenter")%></td>
				<td rowspan="2" width="10%" ><font size=-2><%=objRS("OtherDx")%></td>

			</tr>

			<tr>
				<td><font size=-2>Home: <%=objRS("HomePhone")%></td>
				<td></td>
				<td><font size=-2>HCRNA</td>
				<td><font size=-2><%If objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCVRNA")="Positive" then response.write"+"%></td>

				<td><font size=-2>HCAb<%If objRS("HCAb")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" then response.write"+"%></td>

				<td></td>


				<td><font size=-2><%=objRS("PreviousHLA")%></td>
				<td colspan="2"><font size=-2>Consented for HCV organ: <%If objRS("AcceptHCV")="1" then response.write"yes" else response.write"no"%></td>

			</tr>
			<tr>
				<td><font size=-2>Pager: <%=objRS("Pager")%></td>
				<td colspan="3"><font size=-2>Cell phone: <%=objRS("CellPhone")%></td>
				<td colspan="3" align="center"><font size=-2>Work phone: <%=objRS("WorkPhone")%></td>
				<tD colspan="2"><font size=-2>Other phone: <%=objRS("AltPhone")%></td>
				<td ><font size=-2><%=objRS("CommComments")%></td>
			</tr>
			<tr><td colspan="10"><hr></td></tr>
			<%
			objRS5.Close
			Set objRS5 = Nothing

			VarStatus = objRS("UNOSStatus")
			VarABO = objRS("ABO")

			objRS.MoveNext
			Loop%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

' *******************************************************************************************************
' * Step2: Display the Pancreas  alone patients
' *******************************************************************************************************


		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitKP"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "WhatOrgan"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Pancreas"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
			VarABO = "None"
			VarStatus = ""%>
			<center><font size=+1>Pancreas Alone</font></center>

			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%If not objRS("ABO")=VarABO Then response.write "<font size=+1 ><b>Blood Type "&objRS("ABO")&"</b></font>"%></td>
			</tr>
			<tr></tr>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%'If not objRS("UNOSStatus")=VarStatus or not objRS("ABO")=VarABO Then response.write objRS("UNOSStatus")%>
									<%=objRS("UNOSStatus")%></td>
			</tr>

			<tr>
				<td width="20%"><font size=-2><font face="Arial Black"><%=objRS("PatientName")%></font></td>
				<td width="10%"><font size=-2>Blood type <%=objRS("ABO")%></td>
				<td width="4%"><font size=-2>CMVAb</td>
				<td width="4%"><font size=-2><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
				<td width="8%"><font size=-2>PRA-1:</td>
				<td width="10%"><font size=-2>Prior Tx:</td>
				<tD width="14%"><font size=-2>HLA-current</td>
				<td width="10%"><font size=-2><%=objRS("RefName")%></td>
				<td width="10%"><font size=-2>Wt: <b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></b></td>
				<td rowspan="3"><font size=-2><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%></td>
				<td><font size=-2></td>
				<td><font size=-2>HBsAb</td>
				<td><font size=-2><%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
				<td><font size=-2><b><%=objRS("PRAClass1")%></b></td>
				<td><font size=-2><b><%=objRS("PreviousTx")%></b></td>
				<td><font size=-2><b><%=objRS("HLAA1")&","&objRS("HLAA2")&"/"&objRS("HLAB1")&","&objRS("HLAB2")&"/"&objRS("HLADR1")&","&objRS("HLADR2")%></b></td>
				<tD></td>
				<tD></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("HospitalNum")%></td>
				<td width="10%"><font size=-2>Active Date:</td>
				<td><font size=-2>HBsAg</td>
				<td><font size=-2><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
				<td><font size=-2>PRA-2:</td>
				<td></td>
				<td><font size=-2>BW4 <%=objRS("HLABW4")%>
					BW6 <%=objRS("HLABW6")%></td>

				<td colspan="2"><font size=-2><%=objRS("DialysisType")%></td>

			</tr>
			<tr>
				<td><font size=-2><%=objRS("City")%>, <%=objRS("State")%></td>
				<td><font size=-2><b><%=objRS5("StartDate")%></b></td>
				<td><font size=-2>HBcAb</td>
				<td><font size=-2><%If objRS("HBcAb")="Positive" then response.write"+"%>
						<%If objRS("HBcAb")="Negative" then response.write"-"%></td>
				<td><font size=-2><b><%=objRS("PRAClass2")%></b></td>
				<td></td>
				<tD ><font size=-2>HLA-previous</td>
				<td colspan="2"><font size=-2><%=objRS("DialysisCenter")%></td>
				<td rowspan="2" width="10%" ><font size=-2><%=objRS("OtherDx")%></td>

			</tr>

			<tr>
				<td><font size=-2>Home: <%=objRS("HomePhone")%></td>
				<td></td>
				<td><font size=-2>HCRNA</td>
				<td><font size=-2><%If objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCVRNA")="Positive" then response.write"+"%></td>

				<td><font size=-2>HCAb<%If objRS("HCAb")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" then response.write"+"%></td>

				<td></td>
				<td><font size=-2><%=objRS("PreviousHLA")%></td>
				<td colspan="2"><font size=-2>Consented for HCV organ: <%If objRS("AcceptHCV")="1" then response.write"yes" else response.write"no"%></td>

			</tr>
			<tr>
				<td><font size=-2>Pager: <%=objRS("Pager")%></td>
				<td colspan="3"><font size=-2>Cell phone: <%=objRS("CellPhone")%></td>
				<td colspan="3" align="center"><font size=-2>Work phone: <%=objRS("WorkPhone")%></td>
				<tD colspan="2"><font size=-2>Other phone: <%=objRS("AltPhone")%></td>
				<td ><font size=-2><%=objRS("CommComments")%></td>
			</tr>
			<tr><td colspan="10"><hr></td></tr>
			<%
			objRS5.Close
			Set objRS5 = Nothing

			VarStatus = objRS("UNOSStatus")
			VarABO = objRS("ABO")

			objRS.MoveNext
			Loop%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

' *******************************************************************************************************
' * Step3: Display the Islet and Kidney patients
' *******************************************************************************************************


		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitKP"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "WhatOrgan"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Kidney&Islet"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
			VarABO = "None"
			VarStatus = ""%>
			<center><font size=+1>Kidney and Pancreas Islet</font></center>

			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%If not objRS("ABO")=VarABO Then response.write "<font size=+1 ><b>Blood Type "&objRS("ABO")&"</b></font>"%></td>
			</tr>
			<tr></tr>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%'If not objRS("UNOSStatus")=VarStatus or not objRS("ABO")=VarABO Then response.write objRS("UNOSStatus")%>
									<%=objRS("UNOSStatus")%></td>
			</tr>

			<tr>
				<td width="20%"><font size=-2><font face="Arial Black"><%=objRS("PatientName")%></font></td>
				<td width="10%"><font size=-2>Blood type <%=objRS("ABO")%></td>
				<td width="4%"><font size=-2>CMVAb</td>
				<td width="4%"><font size=-2><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
				<td width="8%"><font size=-2>PRA-1:</td>
				<td width="10%"><font size=-2>Prior Tx:</td>
				<tD width="14%"><font size=-2>HLA-current</td>
				<td width="10%"><font size=-2><%=objRS("RefName")%></td>
				<td width="10%"><font size=-2>Wt: <b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></b></td>
				<td rowspan="3"><font size=-2><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%></td>
				<td><font size=-2></td>
				<td><font size=-2>HBsAb</td>
				<td><font size=-2><%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
				<td><font size=-2><b><%=objRS("PRAClass1")%></b></td>
				<td><font size=-2><b><%=objRS("PreviousTx")%></b></td>
				<td><font size=-2><b><%=objRS("HLAA1")&","&objRS("HLAA2")&"/"&objRS("HLAB1")&","&objRS("HLAB2")&"/"&objRS("HLADR1")&","&objRS("HLADR2")%></b></td>
				<tD></td>
				<tD></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("HospitalNum")%></td>
				<td width="10%"><font size=-2>Active Date:</td>
				<td><font size=-2>HBsAg</td>
				<td><font size=-2><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>

				<td><font size=-2>PRA-2:</td>
				<td></td>
				<tD ><font size=-2>BW4 <%=objRS("HLABW4")%>
					BW6 <%=objRS("HLABW6")%></td>
				<td colspan="2"><font size=-2><%=objRS("DialysisType")%></td>

			</tr>
			<tr>
				<td><font size=-2><%=objRS("City")%>, <%=objRS("State")%></td>
				<td><font size=-2><b><%=objRS5("StartDate")%></b></td>
				<td><font size=-2>HBcAb</td>
				<td><font size=-2><%If objRS("HBcAb")="Positive" then response.write"+"%>
						<%If objRS("HBcAb")="Negative" then response.write"-"%></td>

				<td><font size=-2><b><%=objRS("PRAClass2")%></b></td>
				<td></td>
				<td><font size=-2>HLA-previous</td>
				<td colspan="2"><font size=-2><%=objRS("DialysisCenter")%></td>
				<td rowspan="2" width="10%" ><font size=-2><%=objRS("OtherDx")%></td>

			</tr>

			<tr>
				<td><font size=-2>Home: <%=objRS("HomePhone")%></td>
				<td></td>
				<td><font size=-2>HCRNA</td>
				<td><font size=-2><%If objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCVRNA")="Positive" then response.write"+"%></td>

				<td><font size=-2>HCAb<%If objRS("HCAb")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" then response.write"+"%></td>

				<td></td>
				<td><font size=-2><%=objRS("PreviousHLA")%></td>
				<td colspan="2"><font size=-2>Consented for HCV organ: <%If objRS("AcceptHCV")="1" then response.write"yes" else response.write"no"%></td>

			</tr>
			<tr>
				<td><font size=-2>Pager: <%=objRS("Pager")%></td>
				<td colspan="3"><font size=-2>Cell phone: <%=objRS("CellPhone")%></td>
				<td colspan="3" align="center"><font size=-2>Work phone: <%=objRS("WorkPhone")%></td>
				<tD colspan="2"><font size=-2>Other phone: <%=objRS("AltPhone")%></td>
				<td ><font size=-2><%=objRS("CommComments")%></td>
			</tr>
			<tr><td colspan="10"><hr></td></tr>
			<%
			objRS5.Close
			Set objRS5 = Nothing

			VarStatus = objRS("UNOSStatus")
			VarABO = objRS("ABO")

			objRS.MoveNext
			Loop%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

' *******************************************************************************************************
' * Step3: Display the Islet alone patients
' *******************************************************************************************************


		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitKP"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "WhatOrgan"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Pancreas Islet"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
			VarABO = "None"
			VarStatus = ""%>
			<center><font size=+1>Pancreas Islet Alone</font></center>

			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%If not objRS("ABO")=VarABO Then response.write "<font size=+1 ><b>Blood Type "&objRS("ABO")&"</b></font>"%></td>
			</tr>
			<tr></tr>
			<tr><td colspan="10" bgcolor="#dbdbdb"><%'If not objRS("UNOSStatus")=VarStatus or not objRS("ABO")=VarABO Then response.write objRS("UNOSStatus")%>
									<%=objRS("UNOSStatus")%></td>
			</tr>

			<tr>
				<td width="20%"><font size=-2><font face="Arial Black"><%=objRS("PatientName")%></font></td>
				<td width="10%"><font size=-2>Blood type <%=objRS("ABO")%></td>
				<td width="4%"><font size=-2>CMVAb</td>
				<td width="4%"><font size=-2><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
				<td width="8%"><font size=-2>PRA-1:</td>
				<td width="10%"><font size=-2>Prior Tx:</td>
				<tD width="14%"><font size=-2>HLA-current</td>
				<td width="10%"><font size=-2><%=objRS("RefName")%></td>
				<td width="10%"><font size=-2>Wt: <b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></b></td>
				<td rowspan="3"><font size=-2><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%></td>
				<td><font size=-2></td>
				<td><font size=-2>HBsAb</td>
				<td><font size=-2><%If objRS("HBsAb")="Positive" then response.write"+"%>
						<%If objRS("HBsAb")="Negative" then response.write"-"%></td>
				<td><font size=-2><b><%=objRS("PRAClass1")%></b></td>
				<td><font size=-2><b><%=objRS("PreviousTx")%></b></td>
				<td><font size=-2><b><%=objRS("HLAA1")&","&objRS("HLAA2")&"/"&objRS("HLAB1")&","&objRS("HLAB2")&"/"&objRS("HLADR1")&","&objRS("HLADR2")%></b></td>
				<tD></td>
				<tD></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("HospitalNum")%></td>
				<td width="10%"><font size=-2>Active Date:</td>
				<td><font size=-2>HBsAg</td>
				<td><font size=-2><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
				<td><font size=-2>PRA-2:</td>
				<td></td>
				<tD ><font size=-2>BW4 <%=objRS("HLABW4")%>
					BW6 <%=objRS("HLABW6")%></td>
				<td colspan="2"><font size=-2><%=objRS("DialysisType")%></td>

			</tr>
			<tr>
				<td><font size=-2><%=objRS("City")%>, <%=objRS("State")%></td>
				<td><font size=-2><b><%=objRS5("StartDate")%></b></td>
				<td><font size=-2>HBcAb</td>
				<td><font size=-2><%If objRS("HBcAb")="Positive" then response.write"+"%>
						<%If objRS("HBcAb")="Negative" then response.write"-"%></td>
				<td><font size=-2><b><%=objRS("PRAClass2")%></b></td>
				<td></td>
				<td><font size=-2>HLA-previous</td>
				<td colspan="2"><font size=-2><%=objRS("DialysisCenter")%></td>
				<td rowspan="2" width="10%" ><font size=-2><%=objRS("OtherDx")%></td>

			</tr>

			<tr>
				<td><font size=-2>Home: <%=objRS("HomePhone")%></td>
				<td></td>
				<td><font size=-2>HCRNA</td>
				<td><font size=-2><%If  objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCVRNA")="Positive" then response.write"+"%></td>

				<td><font size=-2>HCAb<%If objRS("HCAb")="Negative" then response.write"-"%>
						<%If objRS("HCAb")="Positive" then response.write"+"%></td>

				<td></td>
				<td><font size=-2><%=objRS("PreviousHLA")%></td>
				<td colspan="2"><font size=-2>Consented for HCV organ: <%If objRS("AcceptHCV")="1" then response.write"yes" else response.write"no"%></td>

			</tr>
			<tr>
				<td><font size=-2>Pager: <%=objRS("Pager")%></td>
				<td colspan="3"><font size=-2>Cell phone: <%=objRS("CellPhone")%></td>
				<td colspan="3" align="center"><font size=-2>Work phone: <%=objRS("WorkPhone")%></td>
				<tD colspan="2"><font size=-2>Other phone: <%=objRS("AltPhone")%></td>
				<td ><font size=-2><%=objRS("CommComments")%></td>
			</tr>
			<tr><td colspan="10"><hr></td></tr>
			<%
			objRS5.Close
			Set objRS5 = Nothing

			VarStatus = objRS("UNOSStatus")
			VarABO = objRS("ABO")

			objRS.MoveNext
			Loop%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

		oConn.Close
		Set oConn = Nothing%>
					</p>
	</body>

</html>
