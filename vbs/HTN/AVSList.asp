<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
<%If Session("user_id")="sahmad" or  Session("user_id")="mpeccoud" or Session("user_id")="brittm" or  Session("user_id")="wautersj" then%>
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
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>


<br><center><font size=+2>UWMC Hypertension Clinic</font></center>
						<center><font size=+1>Adrenal Vein Sampling List as of <%=Date%> </font></center>
						<br>
						<br>

		<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>		<td bgcolor="#dbdbdb" align="Center" ><font face="Arial Black">Name</font></td>
									<td bgcolor="#dbdbdb" align="Center" ><font face="Arial Black">Date</font></td>
									<td bgcolor="#dbdbdb" align="Center" ><font face="Arial Black">Place</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">IVC Cort</font></td>
									<td bgcolor="#dbdbdb" align="Center"><font face="Arial Black">R AD Cort</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">L Ad Cort</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">IVC Aldo</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">R Ad Aldo</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">L Ad Aldo</font></td>
									<td bgcolor="#dbdbdb" align="Center">R Cort Ratio</td>
									<td bgcolor="#dbdbdb" align="Center">Quality R</td>
									<td bgcolor="#dbdbdb" align="Center">L Cort Ratio</td>
									<td bgcolor="#dbdbdb" align="Center">Quality L</td>
									<td bgcolor="#dbdbdb" align="Center">R Ad Ratio</td>
									<td bgcolor="#dbdbdb" align="Center">L Ad Ratio</td>

						</tr>
	<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * from listHTNAVS ", Oconn, 1, 3

						Do While Not objRS1.EOF%>
						<tr>		<td align="center"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></td>
									<td align="center"><%=objRS1("AVSDate")%></td>
									<td align="center"><%=objRS1("Place")%></td>
									<td align="center"><%=objRS1("IVCCort")%></td>
									<td align="center"><%=objRS1("RADCort")%></td>
									<td align="center"><%=objRS1("LADCort")%></td>
									<td align="center"><%=objRS1("IVCAldo")%></td>
									<td align="center"><%=objRS1("RAdAldo")%></td>
									<td align="center"><%=objRS1("LAdAldo")%></td>
									<td align="center"><%=Round(objRS1("RCortRatio"),4)%></td>
									<td align="center"><%=objRS1("QualityR")%></td>
									<td align="center"><%=Round(objRS1("LCortRatio"),4)%></td>
									<td align="center"><%=objRS1("QualityL")%></td>
									<td align="center"><%=Round(objRS1("RAdRatio"),4)%></td>
									<td align="center"><%=Round(objRS1("LAdRatio"),4)%></td>
									
						</tr>
						<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing	%>
							
						</table>					
<%					
					oConn.Close
					Set oConn = Nothing%>
					</p>
					
					
	</body>
<%end If%>
</html>
