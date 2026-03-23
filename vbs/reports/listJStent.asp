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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>

<%

Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListJStentRemoved"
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
<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>J-Stent for Patients Transplanted between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF%>
<tr>
    <td><%=objRS1("PatientName") %>&nbsp;</td>
    <td><%=objRS1("HospitalNum") %>&nbsp;</td>
    <td><%if objRS1("Coumadin mgd UW ACC") then response.write "Yes"%>&nbsp;</td>
    <td><%=objRS1("TxDate") %>&nbsp;</td>
    <td><%=objRS1("#JStents")%>&nbsp;</td>
    <td><%=objRS1("StentToFoley") %>&nbsp;</td>
    <td><%=objRS1("RemovedDate") %>&nbsp;</td>
    <td><%=objRS1("Event") %>&nbsp;</td>
</tr>

<%
objRS1.MoveNext

Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					Set objParm1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select  dbo.PatientDemographic.PatientID, dbo.PatientDemographic.LastName, dbo.PatientDemographic.FirstName, dbo.PatientDemographic.HospitalNum,PatientDemographic.CoumadinManagedACC , dbo.Events.Type, EventDate AS AddedDate FROM  dbo.PatientDemographic INNER JOIN dbo.Events ON dbo.PatientDemographic.PatientID = dbo.Events.PatientID WHERE  (dbo.Events.Type = N'J-Stent Added') and (EventDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  ) ORDER BY AddedDate  " , Oconn, 1, 3
		
	
		%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>PatientName</th>
<th>HospitalNum</th>
<th>Coumadin mgd UW ACC</th>
<th>J-stent Added Date</th>
<th>Removed Date</th>
<th>Event</th>

<%Do while not objRS1.EOF
Set objRS2 = Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select dbo.Events.Type, EventDate  FROM  dbo.Events  WHERE PatientID = '"&objRS1("PatientID")&"' and  EventDate > '"&objRS1("AddedDate")&"' and (dbo.Events.Type = N'J-Stent Removed') ORDER BY  EventDate  " , Oconn, 1, 3


 %>
                <tr><td><%=objRS1("Lastname")&", "&objRS1("Firstname")%></td>
                <td><%=objRS1("HospitalNum")%></td>
                <td><%If objRS1("CoumadinManagedACC") then response.write "Yes"%></td>
                <td><%=objRS1("AddedDate")%></td>
                <td><%if objRS2.EOF then response.write "" else response.write objRS2("EventDate")%></td>
                <td><%if objRS2.EOF then response.write "" else response.write objRS2("Type")%></td>
              
                </tr>
                <%

 objRS2.Close
Set objRS2 = Nothing
              
objRS1.MoveNext
 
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