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
					Dim objRS1
					Dim objParm1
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
strOpen = "Select * from max_adm.listKPQuarterlyMDs order by LName, Fname "
objRS1.Open strOpen , Oconn, 1, 3
							
							%>
<table border=0 cellpadding="0" cellspacing="0" width="100%" >
<%Do while not objRS1.EOF%>

<tr><td width="27%" align="center"><font size=+0.5><textarea  style="border: none; overflow: hidden; font-weight: bold" rows=6 cols=25 ><% =objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%><%if Len(objRS1("Address1"))>0 then response.Write vbCrLf&objRS1("Address1")%><%if Len(objRS1("Address2"))>0 then response.Write vbCrLf&objRS1("Address2")%><%=vbCrLf&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></textarea></td>
	<td width="4%"></td>
	<%objRS1.MoveNext
	if  not objRS1.EOF then%>
	<td  width="40%"  align="center"><font size=+0.5><textarea style="border: none; overflow: hidden; font-weight: bold"  rows=6 cols=30 ><% =objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%><%if Len(objRS1("Address1"))>0 then response.Write vbCrLf&objRS1("Address1")%><%if Len(objRS1("Address2"))>0 then response.Write vbCrLf&objRS1("Address2")%><%=vbCrLf&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></textarea></td>
	<%End If%>
	<td width="5%"></td>
	<%objRS1.MoveNext
	if not objRS1.EOF then%>
	<td width="24%" align="center"><font size=+0.5><textarea style="border: none; overflow: hidden; font-weight: bold"  rows=6 cols=23 ><% =objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%><%if Len(objRS1("Address1"))>0 then response.Write vbCrLf&objRS1("Address1")%><%if Len(objRS1("Address2"))>0 then response.Write vbCrLf&objRS1("Address2")%><%=vbCrLf&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></textarea></td>
    <%End If%>
</tr>

<%if not objRS1.EOF then objRS1.MoveNext
Loop%>	
</table>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
