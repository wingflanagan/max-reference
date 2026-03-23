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
					Dim PersonCounter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Donors as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListDonors "
If len(Request.Form("txtStatus"))>0 then 
	strOpen = strOpen & " where PatientStatus='"&Request.Form("txtStatus")&"' order by DonorAgree, PatientName "
elseif len(Request.QueryString("ORD"))>0 then
    strOpen = strOpen & " where PatientStatus='"&Request.QueryString("PS")&"' order by "&Request.QueryString("ORD")&" "
End If
objRS1.Open strOpen , Oconn, 1, 3
PersonCounter=0
	If not objRS1.EOF then%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<th>PatientStatus</th>
<th><a href="../reports/listDonors.asp?ORD=DonorAgree&PS=<%=objRS1("PatientStatus")%>">DonorType</a></th>
<th><a href="../reports/listDonors.asp?ORD=PatientName&PS=<%=objRS1("PatientStatus")%>">DonorName</a></th>
<th><a href="../reports/listDonors.asp?ORD=HospitalNum&PS=<%=objRS1("PatientStatus")%>">U#</a></th>
<th><a href="../reports/listDonors.asp?ORD=ReferralDate&PS=<%=objRS1("PatientStatus")%>">ReferralDate</a></th>
<th><a href="../reports/listDonors.asp?ORD=ABO&PS=<%=objRS1("PatientStatus")%>">ABO</a></th>
<th><a href="../reports/listDonors.asp?ORD=RecipientName&PS=<%=objRS1("PatientStatus")%>">RecipientName</a></th>
<th><a href="../reports/listDonors.asp?ORD=RecipientAge&PS=<%=objRS1("PatientStatus")%>">RecipientAge</a></th>
<th><a href="../reports/listDonors.asp?ORD=RecipientABO&PS=<%=objRS1("PatientStatus")%>">RecipientABO</a></th>
<th><a href="../reports/listDonors.asp?ORD=RecipientStatus&PS=<%=objRS1("PatientStatus")%>">RecipientStatus</a></th>
<th><a href="../reports/listDonors.asp?ORD=Transferred&PS=<%=objRS1("PatientStatus")%>">DenialDate</a></th>
<th><a href="../reports/listDonors.asp?ORD=TransferList&PS=<%=objRS1("PatientStatus")%>">DenialReason</a></th>
<th><a href="../reports/listDonors.asp?ORD=LastComm&PS=<%=objRS1("PatientStatus")%>">LastComm</a></th>
<th>Communication</th>
<%End IF
Do while not objRS1.EOF
PersonCounter = PersonCounter+1%>
	<tr>
	<td><%=PersonCounter%>&nbsp;</td>
    <td><%=objRS1("PatientStatus")%>&nbsp;</td>
    <td><%=objRS1("DonorAgree")%>&nbsp;</td>
    <td><%=objRS1("PatientName")%>&nbsp;</td>
    <td><%=objRS1("HospitalNum")%>&nbsp;</td>
    <td><%=objRS1("ReferralDate")%>&nbsp;</td>
    <td><%=objRS1("ABO")%>&nbsp;</td>
    <td><%If len(objRS1("ChildRecName"))>0 then response.write objRS1("ChildRecName")&"("&objRS1("RecipientName")&")" else response.write objRS1("RecipientName")%>&nbsp;</td>
    <td><%=objRS1("RecipientAge")%>&nbsp;</td>
    <td><%=objRS1("RecipientABO")%>&nbsp;</td>
    <td><%=objRS1("RecipientStatus")%>&nbsp;</td>
    <td><%=objRS1("Transferred")%>&nbsp;</td>
    <td><%=objRS1("TransferList")%>&nbsp;</td>
    <td><%=objRS1("LastComm")%>&nbsp;</td>
    <td><%=objRS1("Communication")%>&nbsp;</td>
    </tr>
<%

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
