<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">



	</head>

<body  bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
<p>	
		
				
				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim PersonCounter
					Dim iReason
					PersonCounter = 0


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")

				%>
				
				<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>List of Clearance Requested Insurances between <%=Request.Form("txtStart")%> to <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
				
				<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						if Request.Form("txtOrgan")="Liver" then
						strSQL = "Select * from max_adm.qFinanceListRequested where VerifyInsByDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' and Organ = 'Liver' order by VerifyInsByDate, PatientID"
						Elseif Request.Form("txtOrgan")="Kidney/Pancreas" then
						strSQL = "Select * from max_adm.qFinanceListRequested where VerifyInsByDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' and Organ <> 'Liver' order by VerifyInsByDate, PatientID"
						Else
						strSQL = "Select * from max_adm.qFinanceListRequested where VerifyInsByDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by VerifyInsByDate, PatientID"
						End If
						
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>



						<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<th>#</th>
						<th  align="center">Patient <font color="Red">*</font></th>
						<th  align="center">U#</th>
						<th  align="center">Asked For </th>
						<th  align="center">Due By </th>
						<th  align="center">Verified On <font color="Red">*</font></th>
						<th  align="center">Verified By <font color="Red">*</font></th>
						<th align="center">Organ</th>
						<th  align="center">Insurance</th>
						<th  align="center">Status</th>
						<%Do While not objRS.EOF%>
						<%PersonCounter = PersonCounter+1%>
						<TR><td><%=PersonCounter%></td>
						<TD align="center"><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</TD>
						<TD align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS("ClearanceAskedDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("VerifyInsByDate")%> &nbsp; </TD>
						<TD align="center"><%=Left(objRS("VerifiedOn"),10)%> &nbsp; </TD>
						<TD align="center"><%=objRS("VerifiedBy")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Organ")%> &nbsp; </TD>
						<TD align="center"><%=objRS("OrderNum")&". "&objRS("Type")%>
											<%if objRS("Type")="Private Insurance"  then response.Write ":"%>
											<%=" "&objRS("GroupName")%> &nbsp; </TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
					

						</TR>
							<%objRS.MoveNext
					
						Loop%>
						</table>
					<%objRS.Close
					Set objRS = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>

			</body>

</html>
