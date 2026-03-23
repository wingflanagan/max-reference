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
					Dim sql
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim apptDt
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim PersonCounter
					Dim MindRS
					Dim MindRS1
					Dim apptStatus
					Dim conn_mind,conn_mindh
					Dim iReason
					PersonCounter = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1

                   


Set objRS1 =  Server.CreateObject("ADODB.Recordset")
If Len(Request.Form("txtSide"))>0 then
        If Len(Request.Form("txtNC"))>0 then
        objRS1.Open "Select * from max_adm.ListTestsRequested Where (TestDueDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ) and TestingSide='"&Request.Form("txtSide")&"' and NurseCoordID='"&Request.Form("txtNC")&"'  Order by Nurse, TestDueDate,Patient ", Oconn, 1, 3
        Else
        objRS1.Open "Select * from max_adm.ListTestsRequested Where (TestDueDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and TestingSide='"&Request.Form("txtSide")&"' Order by Nurse, TestDueDate, Patient ", Oconn, 1, 3
        End If
Else
        If Len(Request.Form("txtNC"))>0 then
        objRS1.Open "Select * from max_adm.ListTestsRequested Where (TestDueDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ) and NurseCoordID='"&Request.Form("txtNC")&"'  Order by Nurse, TestDueDate,Patient ", Oconn, 1, 3
        Else
        objRS1.Open "Select * from max_adm.ListTestsRequested Where (TestDueDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') Order by Nurse, TestDueDate, Patient ", Oconn, 1, 3
        End If
End If
	%>
	
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Test Due between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
	<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>#</th>
						<th  align="center">Requested by</th>
						<th  align="center">Patient Name</th>
						<th  align="center">U#</th>
						<th align="center">Test Name</th>
						<th  align="center">Due Date</th>
						<th  align="center">Schedulor</th>
						<th  align="center">Date Scheduled</th>
						<th  align="center">Date Cancelled</th>
						<th  align="center">Comments</th>
						<th  align="center">NC</th>
						
						<%Do While not objRS1.EOF
						
						%>
						<%PersonCounter = PersonCounter+1%>
						<TR>
						<td width="5%" align="center"><%=PersonCounter%></td>
						<TD width="10%" align="center"><%=objRS1("TestingSide")%> &nbsp; </TD>
						<TD width="15%" align="center"><%=objRS1("Patient")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("HospitalNum")%> &nbsp; </TD>
						<TD width="15%" align="center"><%=objRS1("TestName")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("TestDueDate")%> &nbsp; </TD>
						<TD width="10%" align="center"> <%=objRS1("EmployFName")%>&nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("DateScheduled")%>&nbsp;</TD>
						<TD width="10%" align="center"><%=objRS1("DateCancelled")%>&nbsp;</TD>
						<TD width="15%" align="center"> <%=objRS1("Comments")%>&nbsp; </TD>
						<TD width="35%" align="center"> <%=objRS1("Nurse")%>&nbsp; </TD>
						</TR>
						<%objRS1.MoveNext
					
						Loop
												
						%>
						</table>					
	
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                   
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
