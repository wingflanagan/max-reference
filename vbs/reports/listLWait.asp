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
					Dim strSQL5
					Dim objRS5
					Dim objCmd
					Dim YearCounter
					Dim PersonCounter
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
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
						<center><font size=+1>Liver Waiting List as of <%=Date%> </font></center>
						<br>
						<br>

		<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitL"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "UNOS"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Status 1"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
			VarABO = "None"%>
			<br ><font size=+1 ><b>Status 1</b></font>
			<hr>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>
			<tr><td colspan="7" bgcolor="#dbdbdb"><%If not objRS("ABO")=VarABO Then response.write "Blood Type "&objRS("ABO")%></td>
			</tr>
			<tr>
				<td width="25%"><font size=-2><font face="Arial Black"><a href="../Pre-tx/activesheet.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"><%=objRS("PatientName")%></a></font></td>
				<td width="10%"><font size=-2>Blood type <%=objRS("ABO")%></td>
				<td width="7%"><font size=-2>CMVAb</td>
				<td width="4%"><font size=-2><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>
				<td width="16%"><font size=-2>Ht: <b><%=objRS("cmHeight")%></b></td>
				<td width="8%"><font size=-2><%=objRS("UNOSStatus")%></td>
				<tD rowspan="2"><font size=-2><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%></td>
				<td><font size=-2></td>
				<td><font size=-2>HBsAg</td>
				<td><font size=-2><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
				<td><font size=-2>Wt: <b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></b></td>
				<td><font size=-2></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("HospitalNum")%></td>
				<td width="10%"><font size=-2>Active Date:</td>
				<td><font size=-2>HBcAb</td>
				<td><font size=-2><%If objRS("HBcAb")="Positive" then response.write"+"%>
						<%If objRS("HBcAb")="Negative" then response.write"-"%></td>
				<td><font size=-2>BMI: <b><%If objRS("BMI")>0 then response.write Round(objRS("BMI"),1)%></b></td>
				<td></td>
				<tD rowspan="2"><font size=-2><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("City")%>, <%=objRS("State")%></td>
				<td><font size=-2><b><%=objRS5("StartDate")%></b></td>
				<td><font size=-2>HCRNA</td>
				<td><font size=-2><%If objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCVRNA")="Positive" then response.write"+"%></td>

				<td><font size=-2>Wt Range: <b><%=objRS("WeightRange")%></b></td>
				<td></td>
				<td></td>
			</tr>
			<tr>
				<td><font size=-2>Home: <%=objRS("HomePhone")%></td>
				<td><font size=-2>MELD: <%=objRS("MELDScore")%></td>
				<td><font size=-2>HCAb</td>
				<td><font size=-2><%If objRS("HCAb")="Negative"  then response.write"-"%>
						<%If objRS("HCAb")="Positive"  then response.write"+"%></td>


				<td colspan="2"><font size=-2>Consented for HCV organ: <%If objRS("AcceptHCV")="1" then response.write"yes" else response.write"no"%></td>
				<tD width="30%"><font size=-2><%=objRS("OtherDx")%></td>
			</tr>
			<tr>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td colspan="2"><font size=-2>Consented for HBVcab organ: <%If objRS("AcceptHBcAb")="1" then response.write"yes" else response.write"no"%></td>
				<tD ></td>
			</tr>
			<tr>
				<td><font size=-2>Pager: <%=objRS("Pager")%></td>
				<td colspan="3"><font size=-2>Cell phone: <%=objRS("CellPhone")%></td>
				<td colspan="2"><font size=-2>Work phone: <%=objRS("WorkPhone")%></td>
				<tD><font size=-2>Other phone: <%=objRS("AltPhone")%></td>
			</tr>
			<tr><td colspan="7"><hr></td></tr>
			<%objRS5.Close
			Set objRS5 = Nothing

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

		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitL"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "UNOS"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "MELD Score"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
		VarABO = "None"%>
			<br><font size=+1><b>MELD Score</b></font>
			<hr>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>
			<tr><td colspan="7" bgcolor="#dbdbdb"><%If not objRS("ABO")=VarABO Then response.write "Blood Type "&objRS("ABO")%></td>
			<tr>
				<td width="25%"><font size=-2><font face="Arial Black"><a href="../Pre-tx/activesheet.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"><%=objRS("PatientName")%></a></font></td>
				<td width="10%"><font size=-2>Blood type <%=objRS("ABO")%></td>
				<td width="7%"><font size=-2>CMVAb</td>
				<td width="4%"><font size=-2><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>

				<td width="16%"><font size=-2>Ht: <b><%=objRS("cmHeight")%></b></td>
				<td width="8%"></td>
				<tD rowspan="2"><font size=-2><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%></td>
				<td><font size=-2></td>
				<td><font size=-2>HBsAg</td>
				<td><font size=-2><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
				<td><font size=-2>Wt: <b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></b></td>
				<td><font size=-2></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("HospitalNum")%></td>
				<td width="10%"><font size=-2>Active Date:</td>
				<td><font size=-2>HBcAb</td>
				<td><font size=-2><%If objRS("HBcAb")="Positive" then response.write"+"%>
						<%If objRS("HBcAb")="Negative" then response.write"-"%></td>
				<td><font size=-2>BMI: <b><%If objRS("BMI")>0 then response.write Round(objRS("BMI"),1)%></b></td>
				<td></td>
				<tD rowspan="2"><font size=-2><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("City")%>, <%=objRS("State")%></td>
				<td><font size=-2><b><%=objRS5("StartDate")%></b></td>
				<td><font size=-2>HCRNA</td>
				<td><font size=-2><%If objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCVRNA")="Positive" then response.write"+"%></td>
				<td><font size=-2>Wt Range: <b><%=objRS("WeightRange")%></b></td>
				<td></td>
			</tr>
			<tr>
				<td><font size=-2>Home: <%=objRS("HomePhone")%></td>
				<td><font size=-2>MELD: <%=objRS("MELDScore")%></td>
				<td><font size=-2>HCAb</td>
				<td><font size=-2><%If objRS("HCAb")="Negative"  then response.write"-"%>
						<%If objRS("HCAb")="Positive"  then response.write"+"%></td>
				<td colspan="2"><font size=-2>Consented for HCV organ: <%If objRS("AcceptHCV")="1" then response.write"yes" else response.write"no"%></td>
				<tD width="30%"><font size=-2><%=objRS("OtherDx")%></td>
			</tr>
			<tr>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td colspan="2"><font size=-2>Consented for HBVcab organ: <%If objRS("AcceptHBcAb")="1" then response.write"yes" else response.write"no"%></td>
				<tD ></td>
			</tr>

			<tr>
				<td><font size=-2>Pager: <%=objRS("Pager")%></td>
				<td colspan="3"><font size=-2>Cell phone: <%=objRS("CellPhone")%></td>
				<td colspan="2"><font size=-2>Work phone: <%=objRS("WorkPhone")%></td>
				<tD><font size=-2>Other phone: <%=objRS("AltPhone")%></td>
			</tr>
			<tr><td colspan="7"><hr></td></tr>
			<%objRS5.Close
			Set objRS5 = Nothing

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

		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitL"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "UNOS"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Status 7"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
		VarABO = "None"%>
			<br><font size=+1><b>Status 7</b></font>
			<hr>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3%>
			<tr><td colspan="7" bgcolor="#dbdbdb"><%If not objRS("ABO")=VarABO Then response.write "Blood Type "&objRS("ABO")%></td>
			<tr>
				<td width="25%"><font size=-2><font face="Arial Black"><a href="../Pre-tx/activesheet.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"><%=objRS("PatientName")%></a></font></td>
				<td width="10%"><font size=-2>Blood type <%=objRS("ABO")%></td>
				<td width="7%"><font size=-2>CMVAb</td>
				<td width="4%"><font size=-2><%If objRS("CMVAb")="Negative" then response.write"-"%>
						<%If objRS("CMVAb")="Positive" then response.write"+"%></td>

				<td width="16%"><font size=-2>Ht: <b><%=objRS("cmHeight")%></b></td>
				<td width="8%"><font size=-2><%=objRS("UNOSStatus")%></td>
				<tD rowspan="2"><font size=-2><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("Age")%></td>
				<td><font size=-2></td>
				<td><font size=-2>HBsAg</td>
				<td><font size=-2><%If objRS("HBsAg")="Positive" then response.write"+"%>
						<%If objRS("HBsAg")="Negative" then response.write"-"%></td>
				<td><font size=-2>Wt: <b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></b></td>
				<td><font size=-2></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("HospitalNum")%></td>
				<td width="10%"><font size=-2>Active Date:</td>
				<td><font size=-2>HBcAb</td>
				<td><font size=-2><%If objRS("HBcAb")="Positive" then response.write"+"%>
						<%If objRS("HBcAb")="Negative" then response.write"-"%></td>
				<td><font size=-2>BMI: <b><%If objRS("BMI")>0 then response.write Round(objRS("BMI"),1)%></b></td>
				<td></td>
				<tD rowspan="2"><font size=-2><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%></td>
			</tr>
			<tr>
				<td><font size=-2><%=objRS("City")%>, <%=objRS("State")%></td>
				<td><font size=-2><b><%=objRS5("StartDate")%></b></td>
				<td><font size=-2>HCRNA</td>
				<td><font size=-2><%If objRS("HCVRNA")="Negative" then response.write"-"%>
						<%If objRS("HCVRNA")="Positive" then response.write"+"%></td>
				<td><font size=-2>Wt Range: <b><%=objRS("WeightRange")%></b></td>
				<td></td>
			</tr>
			<tr>
				<td><font size=-2>Home: <%=objRS("HomePhone")%></td>
				<td><font size=-2>MELD: <%=objRS("MELDScore")%></td>
				<td><font size=-2>HCAb</td>
				<td><font size=-2><%If objRS("HCAb")="Negative"  then response.write"-"%>
						<%If objRS("HCAb")="Positive"  then response.write"+"%></td>
				<td colspan="2"><font size=-2>Consented for HCV organ: <%If objRS("AcceptHCV")="1" then response.write"yes" else response.write"no"%></td>
				<tD width="30%"><font size=-2><%=objRS("OtherDx")%></td>
			</tr>
			<tr>
				<td></td>
				<td></td>
				<td></td>
				<td></td>
				<td colspan="2"><font size=-2>Consented for HBVcab organ: <%If objRS("AcceptHBcAb")="1" then response.write"yes" else response.write"no"%></td>
				<tD ></td>
			</tr>

			<tr>
				<td><font size=-2>Pager: <%=objRS("Pager")%></td>
				<td colspan="3"><font size=-2>Cell phone: <%=objRS("CellPhone")%></td>
				<td colspan="2"><font size=-2>Work phone: <%=objRS("WorkPhone")%></td>
				<tD><font size=-2>Other phone: <%=objRS("AltPhone")%></td>
			</tr>
			<tr><td colspan="7"><hr></td></tr>
			<%objRS5.Close
			Set objRS5 = Nothing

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
