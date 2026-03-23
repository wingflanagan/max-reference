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
					Dim objRS3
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
		objCmd.CommandText = "ListUSSchedule"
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
		
		
		
	%>
<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>Ultrasound Schedule for Liver Transplant between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th  align="center">Date</th>
						<th  align="center">&nbsp;</th>
						<th  align="center">Time</th>
						<th  align="center">Patient Name</th>
						<th  align="center">___U#___</th>
						<th  align="center">Diagnosis</th>
						<th align="center">Test Name</th>
						<th  align="center">Mark</th>
						<th  align="center">Flow</th>
						<th  align="center">4S</th>
						<th  align="center">Sched</th>
						
						<%Do While not objRS1.EOF
						
						Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select* from max_adm.qLiverDx Where PatientID='"&objRS1("PatientID")&"'  ", oConn, 1, 3
					
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select* from TestScheduling Where PatientID='"&objRS1("PatientID")&"' and TestName='Liver Bx-Perc' and DateScheduled='"&objRS1("DateScheduled")&"' and DateCancelled is Null  ", oConn, 1, 3
			
					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from TestScheduling Where PatientID='"&objRS1("PatientID")&"' and (TestName='Liver Bx-Perc' or TestName='Liver Bx-Transjugular') and DateScheduled='"&objRS1("DateScheduled")&"' and DateCancelled is Null ", oConn, 1, 3
			
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from TestScheduling Where PatientID='"&objRS1("PatientID")&"' and TestName='Liver Bx-Transjugular' and DateScheduled='"&objRS1("DateScheduled")&"' and DateCancelled is Null ", oConn, 1, 3
			
			
		%>
						
						<TR>
						<TD width="10%" align="center"><%=objRS1("DateScheduled")%>&nbsp;</TD>
						<TD width="5%" align="center">T</TD>
						<TD width="10%" align="center"><%=right(objRS1("TimeScheduled"),11)%>&nbsp;</TD>
						<TD width="15%" align="center"><%=objRS1("Patient")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("HospitalNum")%> &nbsp; </TD>
						<TD width="30%" align="center"> <font size=-2><%if len(objRS("PrimDx"))>0 then response.Write Right(objRS("PrimDx"),Len(objRS("PrimDx"))-6)%> <%=objRS("PrimDxSpecify")%>	<%if len(objRS("SecDx"))>0 then response.Write Right(objRS("SecDx"),Len(objRS("SecDx"))-6)%> <%=objRS("SecDxSpecify")%> <%=objRS("OtherDx")%>&nbsp;</font> </TD>
						<TD width="20%" align="center"><font size=-2><%=objRS1("TestName")%> <%If not objRS2.EOF then response.Write "+ "&objRS2("TestName")%> <%if not objRS4.EOF then response.Write "+ "& objRS4("TestName")%> </font> </TD>
						<TD width="5%" align="center"><%if objRS1("TestName")="Abdominal US guided Liver Bx" or not objRS2.EOF then response.Write "X"%> &nbsp; </TD>
						<TD width="5%" align="center">X</TD>
						<TD width="5%" align="center"><%if objRS1("TestName")="Abdominal US guided Liver Bx" or not objRS3.EOF then response.Write "X"%> &nbsp; </TD>
						<TD width="5%" align="center">JW</TD>
						</TR>
							<%objRS1.MoveNext
						objRS.Close
						Set objRS = Nothing
						objRS2.Close
						Set objRS2 = Nothing
						objRS3.Close
						Set objRS3 = Nothing
						objRS4.Close
						Set objRS4 = Nothing
						Loop
						%>	
						</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					Set objParm1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
