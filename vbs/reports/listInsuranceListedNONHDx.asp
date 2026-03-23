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
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Listed Patients with Non-HDx Payor as of <%=Date%> </font></center>
						<br>
						<br>
<%
Set objCmd = Server.CreateObject("ADODB.command")

		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListInsuranceListedNonHDx"
		objCmd.CommandType = adCmdStoredProc

		Set objRS1 = objCmd.Execute%>

<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th  align="center">Patient <font color="Red">*</font></th>
						<th  align="center">U#</th>
						<th  align="center">Insurance</th>
						<th  align="center">Verified</th>
						<th  align="center">Current On</th>
						<th  align="center">Eligible On</th>
						<th align="center">Organ</th>
						<th  align="center">Status</th>
						<%Do While not objRS1.EOF%>

						<TR>
						<TD align="center"><%=objRS1("LastName")%>, <%=objRS1("FirstName")%>&nbsp;</TD>
						<TD align="center"><%=objRS1("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS1("OrderNum")&". "&objRS1("Type")%>
											<%if objRS1("Type")="Private Insurance"  then response.Write ":"%>
											<%=" "&objRS1("GroupName")%> &nbsp; </TD>
						<TD align="center"><%If Len(objRS1("VerifiedOn"))>0 then response.Write "on "&objRS1("VerifiedOn")&" by "&objRS1("VerifiedBy")%> &nbsp; </TD>
						<TD align="center"><%=objRS1("CurrentEligibleOn")%> &nbsp; </TD>
						<TD align="center"><%=objRS1("EligibleDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS1("Organ")%> &nbsp; </TD>
						<TD align="center"><%=objRS1("PatientStatus")%> &nbsp; </TD>
					

						</TR>
							<%objRS1.MoveNext
					
						Loop%>
						</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
Set objCmd = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
