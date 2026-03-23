<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="75" bottommargin="150" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objParm2
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objCmd3
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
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
' * Step1: Display the referral report for donor
' *******************************************************************************************************

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qFaxChildren"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

	
			<center><font size=+3>Children's Living Donor Info for Transplant
			<br>Provided by UW Living Donor Program</font></center>
			<br>
			<br>
			<table border=1 cellpadding="0" cellspacing="0" width="100%" >
					<tr><td ><font face="Arial Black" color="#191995" size=+1>Recipient Name:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Recipient Age:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Cause of ESRD:</font></td>
					</tr>
					<tr><td ><font size=+1><%=objRS("ChildRecName")%>&nbsp; </td>
						<td ><font size=+1><%=objRS("ChildRecAge")%>&nbsp; </td>
						<td ><font size=+1><%=objRS("ChildRecDiagnosis")%>&nbsp; </td>
					</tr>
			</table>
			<br><br><br>	
			<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr><td ><font face="Arial Black" color="#191995" size=+1>Donor Name:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>UWMC #:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>DOB:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Age:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Gender:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Race:</font></td>
					</tr>
					<tr><td ><font size=+1><%=objRS("FirstName")&" "&objRS("LastName")%>&nbsp; </td>
						<td ><font size=+1><%=objRS("HospitalNum")%>&nbsp; </td>
						<td ><font size=+1><%=objRS("DOB")%>&nbsp; </td>
						<td ><font size=+1><%=objRS("PatientAge")%>&nbsp; </td>
						<td ><font size=+1><%=objRS("Gender")%>&nbsp; </td>
						<td ><font size=+1><%=objRS("Race")%>&nbsp; </td>
					</tr>
					<tr><td ><font face="Arial Black" color="#191995" size=+1>Approval Date:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp; </font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Height:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Weight:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp; </font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>UNOS:</font></td>
					</tr>
					<tr><td ><font size=+1><%=objRS("Committee")%>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1><%=objRS("ftHeight")&"ft. "&objRS("inHeight")&"in."%>&nbsp; </td>
						<td ><font size=+1><%=objRS("lbsWeight")&"lbs."%></td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1><%=objRS("UNOSID")%>&nbsp; </td>
					</tr>
			</table>	
			<br><br><br>
			<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
					<tr><td ><font face="Arial Black" color="#191995" size=+1>ABO:</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
					</tr>
					<tr><td ><font size=+1><%=objRS("ABO")%>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
					</tr>
					<tr><td ><font face="Arial Black" color="#191995" size=+1>HLA</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
					</tr>
					
					<tr><td ><font  size=+1><%="A:"&objRS("HLAA1")&"-"&objRS("HLAA2")%></font></td>
						<td ><font  size=+1><%="B:"&objRS("HLAB1")&"-"&objRS("HLAB2")%></font></td>
						<td ><font  size=+1><%="DR:"&objRS("HLADR1")&"-"&objRS("HLADR2")%></font></td>
						<td ><font  size=+1><%="BW:"&objRS("HLABW4")&"-"&objRS("HLABW6")%></font></td>
						<td ><font  size=+1>&nbsp;</font></td>
					</tr>
					<tr><td ><font face="Arial Black" color="#191995" size=+1>Serologies</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>&nbsp;</font></td>
					</tr>
					<tr><td ><font size=+1>Date:<%=objRS("SerologyDate")%>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
					</tr>
					<tr><td ><font  size=+1><%="CMVAb:"&objRS("CMVAb")%>&nbsp;</font></td>
						<td ><font  size=+1><%="EBVIgG:"&objRS("EBVIgG")%>&nbsp;</font></td>
						<td ><font  size=+1><%="HBsAg:"&objRS("HBsAg")%>&nbsp;</font></td>
						<td ><font  size=+1><%="HBsAb:"&objRS("HBsAb")%>&nbsp;</font></td>
						<td ><font  size=+1><%="HBcAb:"&objRS("HBcAb")%>&nbsp;</font></td>
					</tr>
					<tr><td ><font  size=+1><%="HCAb:"&objRS("HCAb")%>&nbsp;</font></td>
						<td ><font  size=+1><%="EBVIgM:"&objRS("EBVIgM")%></font></td>
						<td ><font  size=+1><%="HSV1:"&objRS("HSV1")%></font></td>
						<td ><font  size=+1><%="HSV2:"&objRS("HSV2")%></font></td>
						<td ><font  size=+1><%="RPR:"&objRS("RPR")%></font></td>
					</tr>
					<tr><td ><font  size=+1><%="HIV:"&objRS("HIVScreening")%></font></td>
						<td ><font  size=+1><%="VSV:"&objRS("VZV")%></font></td>
						<td ><font  size=+1><%="HTLV1:"&objRS("HTLV1")%></font></td>
						<td ><font  size=+1><%="HTLV2:"&objRS("HTLV2")%></font></td>
						<td ><font  size=+1>&nbsp;</font></td>
					</tr>
			</table>
			<br><br><br>
			<b><font size=+2>Living Donor's Anatomy of the kidney offered:</b></font>
			<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
					<tr><td ><font face="Arial Black" color="#191995" size=+1></font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Volume</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Size</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Artery</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Vein</font></td>
						<td ><font face="Arial Black" color="#191995" size=+1>Ureter</font></td>
					</tr>
					<tr><td ><font size=+1>Right&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
					</tr>
					<tr><td ><font size=+1>Left &nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
						<td ><font size=+1>&nbsp; </td>
					</tr>
			</table>		
		
	
							
				<%	'Close and dereference database objects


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
