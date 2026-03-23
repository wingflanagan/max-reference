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


					%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListLabels"
If Len(Request.Form("txtOrgan"))>0 then
strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' and Organ='"&Request.Form("txtOrgan")&"' "
ELSE
strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' "
End If
objRS1.Open strOpen , Oconn, 1, 3
	%>
<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
strOpen2 = "Select * from ListLabelsOutsideTx"
If Len(Request.Form("txtOrgan"))>0 then
strOpen2 = strOpen2 & " where TxMonth='"&Request.Form("txtMonth")&"' and Organ='"&Request.Form("txtOrgan")&"' "
ELSE
strOpen2 = strOpen2 & " where TxMonth='"&Request.Form("txtMonth")&"' "
End If
objRS2.Open strOpen2 , Oconn, 1, 3
	%>

<%Do while not objRS1.EOF%>

<table border=0 cellpadding="0" cellspacing="0" width="100%">
<tr><td height=10></td></tr>

<tr><td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
	<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
		<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
</tr>
<tr><td></td></tr>

<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td  height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
<tr><td></td></tr>
<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td ></td>
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>
		<td></td>	
	<%if Not objRS1.EOF then response.write objRS1.MoveNext%>
	<%if objRS1.EOF then%>
		<td height=98 width=264></td>
		<%else%>	
		<td height=98 width=264 align="center"><% =objRS1("FirstName")&" "&objRS1("LastName")&"<br>"&objRS1("Address")%><br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></td>
		<%end If%>	
</tr>
</table>



<%if Not objRS1.EOF then response.write objRS1.MoveNext
if Not objRS1.EOF then%>
<p style="page-break-before: always">
<%End If
Loop%>

<table border=0 cellpadding="0" cellspacing="0" width="100%" >
<tr><td height=30></td></tr>
<%Do while not objRS2.EOF%>

<tr><td height=98 width=264 align="center"><% =objRS2("FirstName")&" "&objRS2("LastName")&"<br>"&objRS2("Address")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%></td>
	<td ></td>
	<%if Not objRS2.EOF then response.write objRS2.MoveNext%>
		<%if objRS2.EOF then%>
		<td height=98 width=264></td>
		<%Else%>
		<td height=98 width=264 align="center"><% =objRS2("FirstName")&" "&objRS2("LastName")&"<br>"&objRS2("Address")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%></td>
		<%end if%>
	<td ></td>
	<%if Not objRS2.EOF then response.write objRS2.MoveNext%>
	<%if objRS2.EOF then%>
		<td height=98 width=264></td>
		<%Else%>
		<td height=98 width=264 align="center"><% =objRS2("FirstName")&" "&objRS2("LastName")&"<br>"&objRS2("Address")%><br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")%></td>
		<%end if%>
</tr>

<%if Not objRS2.EOF then response.write objRS2.MoveNext
Loop%>	



</table>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
objRS2.Close
Set objRS2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
