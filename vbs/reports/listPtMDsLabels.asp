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
					Dim strOpen2
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					
Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from PatientDemographic"
strOpen = strOpen & " where PatientID='"&Request.QueryString("ID")&"' "
objRS1.Open strOpen , Oconn, 1, 3


							
							%>
<br>

<br>
<table border=0 cellpadding="0" cellspacing="0" width="100%" >

<tr><td width="33%" align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td width="1%"></td>
	<td width="32%" align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td width="1%"></td>
	<td width="33%" align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
</tr>
<tr><td><font size=+2><br></td></tr>
<tr><td  align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
</tr>
<tr><td><font size=+2><br></td></tr>
<tr><td align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
</tr>
<tr><td><font size=+2><br></td></tr>
<tr><td align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td ></td>
	<td align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
	<td ></td>
	<td align="center"><font size=+0.5><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")&"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&" "&objRS1("Zipext")%><br><br></td>
</tr>
<%
Set objCmd2 = Server.CreateObject("ADODB.command")
Set objParm2 = Server.CreateObject("ADODB.Parameter")
Set objRS2 = Server.CreateObject("ADODB.recordset")

Set objCmd2.ActiveConnection = Oconn
objCmd2.CommandText = "qProviders"
objCmd2.CommandType = adCmdStoredProc

objParm2.Name = "ID"
objParm2.Type = adInteger
objParm2.Direction = adParamInput
objParm2.Value = Request.QueryString("ID")

objCmd2.Parameters.Append objParm2

Set objRS2 = objCmd2.Execute
%>
<%Do while not objRS2.EOF%>
<tr><td><font size=+2><br></td></tr>
<tr><td  align="center"><font size=+0.5><% =objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Prefixe")%><%if Len(objRS2("Address1"))>0 then response.Write "<br>"&objRS2("Address1")%><%if Len(objRS2("Address2"))>0 then response.Write "<br>"&objRS2("Address2")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%><%if Len(objRS2("Address1"))=0 then response.Write "<br><br>"%><%if Len(objRS2("Address2"))=0 then response.Write "<br><br>"%></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% =objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Prefixe")%><%if Len(objRS2("Address1"))>0 then response.Write "<br>"&objRS2("Address1")%><%if Len(objRS2("Address2"))>0 then response.Write "<br>"&objRS2("Address2")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%><%if Len(objRS2("Address1"))=0 then response.Write "<br><br>"%><%if Len(objRS2("Address2"))=0 then response.Write "<br><br>"%></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% =objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Prefixe")%><%if Len(objRS2("Address1"))>0 then response.Write "<br>"&objRS2("Address1")%><%if Len(objRS2("Address2"))>0 then response.Write "<br>"&objRS2("Address2")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%><%if Len(objRS2("Address1"))=0 then response.Write "<br><br>"%><%if Len(objRS2("Address2"))=0 then response.Write "<br><br>"%></td>
</tr>
<tr><td><font size=+2><br></td></tr>
<tr><td  align="center"><font size=+0.5><% =objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Prefixe")%><%if Len(objRS2("Address1"))>0 then response.Write "<br>"&objRS2("Address1")%><%if Len(objRS2("Address2"))>0 then response.Write "<br>"&objRS2("Address2")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%><%if Len(objRS2("Address1"))=0 then response.Write "<br><br>"%><%if Len(objRS2("Address2"))=0 then response.Write "<br><br>"%></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% =objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Prefixe")%><%if Len(objRS2("Address1"))>0 then response.Write "<br>"&objRS2("Address1")%><%if Len(objRS2("Address2"))>0 then response.Write "<br>"&objRS2("Address2")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%><%if Len(objRS2("Address1"))=0 then response.Write "<br><br>"%><%if Len(objRS2("Address2"))=0 then response.Write "<br><br>"%></td>
	<td ></td>
	<td  align="center"><font size=+0.5><% =objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Prefixe")%><%if Len(objRS2("Address1"))>0 then response.Write "<br>"&objRS2("Address1")%><%if Len(objRS2("Address2"))>0 then response.Write "<br>"&objRS2("Address2")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%><%if Len(objRS2("Address1"))=0 then response.Write "<br><br>"%><%if Len(objRS2("Address2"))=0 then response.Write "<br><br>"%></td>
</tr>
<%if Not objRS2.EOF then response.write objRS2.MoveNext
Loop%>	
</table>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
objRS2.Close
Set objRS2 = Nothing
Set objParm2 = Nothing
	Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
