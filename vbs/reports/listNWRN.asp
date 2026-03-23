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
					Dim objParm3
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim adDate
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adDate = 7
					adText = 200
					adParamInput = 1


					%>
	<br><center>Confidential</center>
	<center>Northwest Renal Network Transplant Survey</center>
	<center>Between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%></center>
	<center>University of Washington, 500008</center>
						<br>
						<br><font size=-1>* Functioning = F, Non-functioning = N, Delayed graft function = D</font>
<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objParm3 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListNWRN"
		objCmd.CommandType = adCmdStoredProc


		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm3.Name = "End"
		objParm3.Type = adText
		objParm3.Size = 50
		objParm3.Direction = adParamInput
		objParm3.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm3

		Set objRS1 = objCmd.Execute
		
					

Do while not objRS1.EOF

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select MedicareNum From Insurance Where PatientID="&objRS1("PatientID")&"  and Len(MedicareNum)>0 " , oConn, 1, 3
		%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<tr>
<td><b>Name</td>
<td><b>Medicare#</td>
<td><b>SSN</td>
<td><b>Date of Birth</td>
<td><b>Mailing Address</td>
<td><b>Physical Address</td>
<td><b>Gender</td>
<td><b>Pre-tx Dialysis</td>
<td><b>Ethnicity</td>
<td><b>Area of Origin</td>
<td><b>Race</td>
<td><b>Self-Reporting of Race</td>
<td><b>Citizenship</td>
<td><b>Nephrologist</td>
<td><b>Tx Date</td>
<td><b>* Current Status</td>
<td><b>Tx Type</td>

</tr>
<tr>
<td width="10%"><font size=-1><%=objRS1("PatientName")%>&nbsp;</td>
<td width="10%"><font size=-1><%if not objRS.EOF then response.write objRS("MedicareNum")%>&nbsp;</td>
<td width="10%"><font size=-1><%=objRS1("SSN")%>&nbsp;</td>
<td width="8%"><font size=-1><%=objRS1("DOB")%>&nbsp;</td>
<td width="18%"><font size=-1><%=objRS1("Address")&", "&objRS1("City")&" "&objRS1("State")&" "&objRS1("Zip")%>&nbsp;</td>
<td width="5%"><font size=-1>&nbsp;</td>
<td width="5%"><font size=-1><%=objRS1("Gender")%>&nbsp;</td>
<td width="8%"><font size=-1><%=objRS1("DialysisType")%>&nbsp;</td>
<td width="8%"><font size=-1><%if objRS1("Ethnicity")="Hispanic" or objRS1("Ethnicity")="Hispanic/Latino" or objRS1("Ethnicity")="Mexican" or objRS1("Ethnicity")="Puerto Rican (Mainland)" or objRS1("Ethnicity")="Puerto Rican (Island)" then response.write "Hispanic" else response.write "Non-Hispanic"%>&nbsp;</td>
<td width="8%"><font size=-1><%if Len(objRS1("HomeCountry"))>0 then response.write objRS1("HomeCountry") else if objRS1("Ethnicity")="Mexican" or objRS1("Ethnicity")="Puerto Rican (Mainland)" or objRS1("Ethnicity")="Puerto Rican (Island)" then response.write objRS1("Ethnicity")%>&nbsp;</td>
<td width="8%"><font size=-1><%if Len(objRS1("Race"))>0 then response.write objRS1("Race") else if objRS1("Ethnicity")="Filipino" or objRS1("Ethnicity")="Japanese" or objRS1("Ethnicity")="Chinese" or objRS1("Ethnicity")="Asian Indian/Indian Sub-Continent" or objRS1("Ethnicity")="Vietnamese" or objRS1("Ethnicity")="Korean" then response.write "Asian" else if objRS1("Ethnicity")="Hispanic/Latino" or objRS1("Ethnicity")="Mexican" or objRS1("Ethnicity")="Puerto Rican (Mainland)" or objRS1("Ethnicity")="Puerto Rican (Island)" then response.write "White"%>&nbsp;</td>
<td width="8%"><font size=-1>Yes</td>
<td width="8%"><font size=-1><%If objRS1("Citizenship")="Non-U.S. Citizen/U.S. Resident" then response.write "US Resident" else if objRS1("Citizenship")="Non-U.S. Citizen/Non-U.S. Resident" then response.write "Non US Citizen" else response.write "US Citizen"%>&nbsp;</td>
<td width="%20"><font size=-1><%=objRS1("FullName")%>&nbsp;</td>
<td width="10%"><font size=-1><%=objRS1("TxDate")%>&nbsp;</td>
<td width="10%"><font size=-1>&nbsp;</td>
<td width="%19"><font size=-1><%=objRS1("KidneyType")&" "&objRS1("ReUnrelated")&" "&objRS1("Specify")%>&nbsp;</td>

</tr>
</table>

<br><br />
<%
objRS.Close
Set objRS= Nothing

objRS1.MoveNext
Loop%>

<%'Close and dereference database objects

objRS1.Close
Set objRS1 = Nothing

					Set objCmd = Nothing
					Set objParm2 = Nothing
					Set objParm3 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
