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
					Dim donorStatus
					Dim objRS1
					Dim strOpen
					Dim recMRN
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim PersonCounter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Living Kidney Donors/UW Recipients Tracking as of <%=Date%> </font></center>
						<br>
						<br>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<tr BGCOLOR="#FB7B60" ALIGN=CENTER>
<td ><FONT COLOR= white><b>Recipient</b></td>
<td><FONT COLOR= white><b>Status</td>
<td><FONT COLOR= white><b>Age</td>
<td><FONT COLOR= white><b>Weight</td>
<td><FONT COLOR= white><b>cPRA</td>
<td><FONT COLOR= white><b>ABO</td>
<td><FONT COLOR= white><b>Donor</td>
<td><FONT COLOR= white><b>DonorABO</td>
<td><FONT COLOR= white><b>Work-up Status</td>
<td><FONT COLOR= white><b>DonorWT</td>
<td><FONT COLOR= white><b>Relationship</td>
<td><FONT COLOR= white><b>NC</td>
<td><FONT COLOR= white><b>DE/NKR</td>
</tr>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.listDonorPreUW "
strOpen = strOpen & " where  DonorStatus='Approved' or DonorStatus='On-hold (pending recipient clearance)'  or DonorStatus='Proceeding'  order by  DonorStatus, RecipientStatus, Recipient,Donor "

objRS1.Open strOpen , Oconn, 1, 3

donorStatus = ""
recMRN = ""
Do while not objRS1.EOF

if not objRS1("DonorStatus")= donorStatus then %>
<tr BGCOLOR="yellow" ALIGN=CENTER>
<td colspan="16"><b><%=objRS1("DonorStatus") %></b></td>
</tr>

<%end if %>
	
	<%if not objRS1("RecipientUWMC")=recMRN then %>
	<tr BGCOLOR="#84BEF1" >
    <td><%=objRS1("Recipient")%>&nbsp;</td>
    <td><%=objRS1("RecipientStatus")%>&nbsp;</td>
    <td><%=objRS1("RecipientAge")%>&nbsp;</td>
    <td><%=objRS1("RecipientWT")%>&nbsp;</td>
    <td><%=objRS1("CPRA")%>&nbsp;</td>
    <td><%=objRS1("RecipientABO")%>&nbsp;</td>
    <%else %>
    <tr>
    <td></td>
    <td></td>
    <td></td>
    <td></td>
    <td></td>
    <td></td>
    <%end if %>
    <td><%=objRS1("Donor")%>&nbsp;</td>
    <td><%=objRS1("DonorABO")%>&nbsp;</td>
    <td><%=objRS1("DonorStatus")%>&nbsp;</td>
    <td><%=objRS1("DonorWT")%>&nbsp;</td>
    <td><%=objRS1("ReUnrelated")%>&nbsp;</td>
    <td><%=objRS1("EmployFName")%>&nbsp;</td>
    <td><%=objRS1("DonorAgree")%></td>   
    </tr>
<%
recMRN = objRS1("RecipientUWMC")
donorStatus = objRS1("DonorStatus")
objRS1.MoveNext

Loop
objRS1.Close
Set objRS1 = Nothing%>



</table>
<%		oConn.Close
		Set oConn = Nothing%>
					</p>
	</body>

</html>
