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
strOpen = "Select * from max_adm.qPtMDDialysisLabel"
If Request.Form("btnSubmit")="Labels for Cara" then
strOpen = strOpen & " where CommitteeDate='"&Request.Form("txtCommitteeDate")&"' and Nurse = 'Cara Havens' order by Lastname "
Elseif Request.Form("btnSubmit")="Labels for Janette" then
strOpen = strOpen & " where CommitteeDate='"&Request.Form("txtCommitteeDate")&"' and Nurse = 'Janette Morantes' order by Lastname "
End If

objRS1.Open strOpen , Oconn, 1, 3
							
							%>
<table border=0 cellpadding="0" cellspacing="0" width="100%" >
<%Do while not objRS1.EOF%>

<tr><td width="27%" align="center"><font size=+0.5><textarea  style="border: none; overflow: hidden; font-weight: bold" rows=6 cols=25 ><% If objRS1("Gender")="M" then response.Write "Mr. " else if objRS1("Gender")="F" then response.Write "Ms. "%><%=objRS1("FirstName")&" "&objRS1("LastName")&vbCrLf&objRS1("Address")&vbCrLf&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></textarea></td>
	<td width="4%"></td>
	<td  width="40%"  align="center"><font size=+0.5><textarea style="border: none; overflow: hidden; font-weight: bold"  rows=6 cols=30 ><% =objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%><%if Len(objRS1("MDAddress1"))>0 then response.Write vbCrLf&objRS1("MDAddress1")%><%if Len(objRS1("MDAddress2"))>0 then response.Write vbCrLf&objRS1("MDAddress2")%><%=vbCrLf&objRS1("MDCity")&", "&objRS1("MDState")&"  "&objRS1("MDZip")%></textarea></td>
	<td width="5%"></td>
	<td width="24%" align="center"><font size=+0.5><textarea style="border: none; overflow: hidden; font-weight: bold"  rows=6 cols=23 ><%=objRS1("Center")&vbCrLf&objRS1("DAddress")&vbCrLf&objRS1("DCity")&", "&objRS1("DState")&"  "&objRS1("DZip")%></textarea></td>
</tr>

<%objRS1.MoveNext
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
