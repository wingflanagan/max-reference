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
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim PersonCounter
					Dim iReason
					PersonCounter = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>

<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListPathologyConf"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm1.Name = "End"
		objParm1.Type = adText
		objParm1.Size = 50
		objParm1.Direction = adParamInput
		objParm1.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm1

		Set objRS1 = objCmd.Execute
		
		Set objRS =  Server.CreateObject("ADODB.Recordset")
		objRS.Open "Select* from max_adm.qLiverTransplants Where TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by TxDate ", oConn, 1, 3
				

	%>
<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>Pathology Conference - Liver Biopsy scheduled between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>#</th>
						<th  align="center">Patient Name</th>
						<th  align="center">U#</th>
						<th align="center">Test Name</th>
						<th  align="center">Testing Date</th>
						<th  align="center">Pathology</th>
						
						<%Do While not objRS1.EOF%>
						<%PersonCounter = PersonCounter+1%>
						<TR>
						<td width="5%" align="center"><%=PersonCounter%></td>
						<TD width="25%" align="center"><%=objRS1("Patient")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("HospitalNum")%> &nbsp; </TD>
						<TD width="15%" align="center"><%=objRS1("TestName")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("DateScheduled")%>&nbsp;</TD>
						<TD width="35%" align="center"> &nbsp; </TD>
						
						</TR>
							<%objRS1.MoveNext
					
						Loop
						
						
						Do While not objRS.EOF%>
						<%PersonCounter = PersonCounter+1%>
						<TR>
						<td width="5%" align="center"><%=PersonCounter%></td>
						<TD width="25%" align="center"><%=objRS("Lastname")&", "&objRS("Firstname")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD width="15%" align="center">Liver Explant and Post Reperfusion</TD>
						<TD width="10%" align="center"><%=objRS("TxDate")%>&nbsp;</TD>
						<TD width="35%" align="center"> &nbsp; </TD>
						
						</TR>
							<%objRS.MoveNext
					
						Loop%>
						</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
objRS.Close
Set objRS = Nothing

					Set objParm1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
