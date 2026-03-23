<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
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
					Dim Counter,sortBy
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					sortBy = Request("sortBy")
					If Len(sortBy) = 0 Then sortBy = "NKRChain,NKRCluster,NKRPosition"
					%>
	<br><center><font size=+2>UWMC Kidney Transplant Program</font>
	<center><font size=+1>Kidney Post-Transplant NKR Patients as of <%=Date%></font>
	<form target="report" action="listNKR.asp" method=post>
	Sorted by <select name=sortBy>
	<option <%If sortBy = "NKRChain,NKRCluster,NKRPosition" Then Response.Write "selected"%> value="NKRChain,NKRCluster,NKRPosition">Chain
	<option <%If sortBy = "ProcDate desc" Then Response.Write "selected"%> value="ProcDate desc">Op Date
	<option <%If sortBy = "RecipientName" Then Response.Write "selected"%> value="RecipientName">Recipient
	<option <%If sortBy = "DonorName" Then Response.Write "selected"%> value="DonorName">Donor
	</select>
  	<input type=submit value=View>
	</form>
	</center>
	<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNKRPost ORDER BY " & sortBy
objRS1.Open strOpen , Oconn, 1, 3
%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th><font size=-1>Chain</th>
<th><font size=-1>Cluster</th>
<th><font size=-1>Position</th>
<th><font size=-1>Recipient Name</th>
<th><font size=-1>Recipient Age</th>
<th><font size=-1>Recipient ABO</th>
<th><font size=-1>Recipient MRN</th>
<th><font size=-1>Recipient Alias</th>
<th><font size=-1>Surgeon</th>
<th><font size=-1>UNOS ID</th>
<th><font size=-1>Donor Name</th>
<th><font size=-1>Donor MRN</th>
<th><font size=-1>Donor ABO</th>
<th><font size=-1>Open/Lap</th>
<th><font size=-1>R/L</th>
<th><font size=-1>Surgeon</th>
<th><font size=-1>UW Op Date</th>
<th><font size=-1>Center</th>
<th><font size=-1>Donor Program</th>
<%Do while not objRS1.EOF%>
<tr><td><font size=-1><%=objRS1("NKRChain") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("NKRCluster") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("NKRPosition") %>&nbsp;</td>
    <td><font size=-1><%If Len(objRS1("RecipientName"))>0 then response.write objRS1("RecipientName") else response.write "NKR" %>&nbsp;</td>
    <td><font size=-1><%=objRS1("RecipientAge") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("RecipientABO") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("RecipientU#") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("NKRAliasNum") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("Surgeon") %>&nbsp;</td>
    <td><font size=-1><%If Len(objRS1("UNOSID"))>0 then response.write objRS1("UNOSID") else response.write objRS1("KLivingUNOSID") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("DonorName") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("DonorU#") %>&nbsp;</td>
    <td align=center><font size=-1><%=objRS1("KABO") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("TypeOP") %>&nbsp;</td>
    <td><font size=-1><%If Len(objRS1("WhereRemoved"))>0 then response.write Left(objRS1("WhereRemoved"),5) else response.write Left(objRS1("KidneyType"),5) %>&nbsp;</td>
    <td><font size=-1><%=objRS1("SurgeonProcuring") %>&nbsp;</td>
    <td><font size=-1><%= objRS1("ProcDate")%>&nbsp;</td>
     <td><font size=-1><%=objRS1("TxCenter") %>&nbsp;</td>
    <td><font size=-1><%=objRS1("DonorAgree") %>&nbsp;</td>
</tr>
<%objRS1.MoveNext
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
oConn.Close
Set oConn = Nothing%>
</body>
</html>