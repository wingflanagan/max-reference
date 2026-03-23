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
					Dim objRS4
					Dim objCmd
					Dim YearCounter
					Dim PersonCounter
					Dim TotalCounter
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim objParm1
					Dim ObjRS
					Dim Counter
					Dim LastYear

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adDate = 7
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Pancreas Transplant Program</font></center>
						<center><font size=+1>Failed Transplants from 1/1/<%=Request.Form("txtFromYear")%> to <%=Date%> </font></center>

<%YearCounter = Request.Form("txtFromYear")
PersonCounter=0
TotalCounter=0
Do while YearCounter <= 2030
PersonCounter=0		%>
		<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		'Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListKPFailed"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "YearCount"
		objParm1.Type = adInteger
		objParm1.Direction = adParamInput
		objParm1.Value = YearCounter
		objCmd.Parameters.Append objParm1

		'objParm2.Name = "EndDate"
		'objParm2.Type = adDate
		'objParm2.Direction = adParamInput
		'objParm2.Value = "12/31/"&YearCounter
		'objCmd.Parameters.Append objParm2

		Set objRS1 = objCmd.Execute

		If not objRS1.EOF then	%>
			<br>Year: <%=YearCounter%>

			<table border=1 cellpadding="0" cellspacing="0" width="100%">
			<th ><font size=-1>total#</font></th></font>
			<th ><font size=-1>year#</font></th></font>
			<th><font size=-1>PatientName</font></th>
			<th><font size=-1>HospitalNum</font></th>
			<th><font size=-1>TxDate</font></th>
			<th><font size=-1>Type</font></th>
			<th><font size=-1>UNOS#</font></th>
			<th><font size=-1>Failure Date</font></th>
			<th><font size=-1>Death Date</font></th>
			<%Do while not objRS1.EOF
			PersonCounter = PersonCounter+1
			TotalCounter = TotalCounter+1
			Response.write "<tr><td><font size=-2>"&TotalCounter&"</font></td>"
			Response.write "<td><font size=-2>"&PersonCounter&"</font></td>"
			Response.write "<td><font size=-2>"&objRS1("PatientName")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("HospitalNum")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("TxDate")& "&nbsp;</font></td>"
			If Len(objRS1("KidneyType"))>0 and Len(objRS1("PancreasType"))>0 then
			Response.write "<td><font size=-2>SPK</font></td>"
			Response.write "<td><font size=-2>"&objRS1("KCadaverUNOSID")& "&nbsp;</font></td>"
			ELSEIF objRS1("RecipientCat")="Pancreas After Kidney" then
			Response.write "<td><font size=-2>PAK</font></td>"
			Response.write "<td><font size=-2>"&objRS1("PCadaverUNOSID")& "&nbsp;</font></td>"
			Else
			Response.write "<td><font size=-2>PTA</font></td>"
			Response.write "<td><font size=-2>"&objRS1("PCadaverUNOSID")& "&nbsp;</font></td>"
			End If
			Response.write "<td><font size=-2>"&objRS1("Failure")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("DeathDate")& "&nbsp;</font></td>"
			objRS1.MoveNext
			Response.write "</tr>"
			Loop%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS1.Close
		Set objRS1 = Nothing
		'Set objParm2 = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

		YearCounter=YearCounter+1
Loop

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
