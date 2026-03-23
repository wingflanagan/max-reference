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
					Dim objRS3
					Dim strSQL3
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim i
					Dim PersonCounter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>
					
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.BioSpecimenSample "
                    If len(Request.Form("txtType"))>0 then
                        strOpen = strOpen & " where SampleType='"&Request.Form("txtType")&"'  order by BarcodeNumber "
                    elseif len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & " where SampleType='"&Request.QueryString("PS")&"'  order by "&Request.QueryString("ORD")&" "
                    
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3
                   

If not objRS1.EOF then

%>
<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Bio Specimen Repository</font></center>
						<center><font size=+1><%=objRS1("SampleType")%> Specimen as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>#</th>
<%

PersonCounter = 0
For i = 2 to objRS1.Fields.Count -1%>
<th><a href="../research/BioSpecimenByType.asp?ORD=<%=objRS1.Fields(i).name%>&PS=<%=objRS1("SampleType")%>"><%=objRS1.Fields(i).name%></a></th>

<%next%>

<%Do while not objRS1.EOF
Response.write "<tr>"%>
<td>
<%PersonCounter = PersonCounter+1
response.write PersonCounter%>
</td>
<%For i = 2 to objRS1.Fields.Count -1
Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>


<%
End If

'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>