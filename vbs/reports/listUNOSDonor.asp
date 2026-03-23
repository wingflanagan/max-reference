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


<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1><%= Request.Form("txtOrgan")%> Patients Transplanted between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> with their UNOS Donor ID Number</font></center>
						<br>
						<br>
<%
if Request.Form("txtOrgan")="Liver" then
Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * From max_adm.listUNOSLiver Where  TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by Lastname, Firstname" , oConn, 1, 3%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing 

elseif Request.Form("txtOrgan")="Heart" then
Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * From max_adm.listUNOSHeart Where PatientType <> 'Outside Tx' and  TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by Lastname, Firstname" , oConn, 1, 3%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing 


elseif Request.Form("txtOrgan")="Lung" then
Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * From max_adm.listUNOSLung Where PatientType <> 'Outside Tx' and TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by Lastname, Firstname" , oConn, 1, 3%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing 


elseif Request.Form("txtOrgan")="Kidney" then
Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * From max_adm.listUNOSKP Where (PancreasType='' or PancreasType is null) and  TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by Lastname, Firstname" , oConn, 1, 3
%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Lastname</th>
<th>Firstname</th>
<th>Middlename</th>
<th>SSN</th>
<th>TxDate</th>
<th>DonorType</th>
<th>DonorID</th>
<th>DonorName</th>
<th>Proc</th>
<%Do while not objRS1.EOF%>
<tr>
<td><%=objRS1("Lastname") %></td>
<td><%=objRS1("Firstname") %></td>
<td><%=objRS1("MiddleName") %></td>
<td><%=objRS1("SSN") %><%=objRS1("AltSSN") %></td>
<td><%=objRS1("TxDate") %></td>
<td><%=objRS1("KidneyType") %></td>
<td><%=objRS1("KCadaverUNOSID") %><%=objRS1("KLivingUNOSID") %></td>
<td><%=objRS1("DonorName") %></td>
<td><%if InStr(objRS1("KidneyType"),"Left") then response.write "101" else if InStr(objRS1("KidneyType"),"Right") then response.write "102" %></td>
</tr>
<%objRS1.MoveNext
Loop %>
</table>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

elseif Request.Form("txtOrgan")="Kidney/Pancreas" then
Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * From max_adm.listUNOSKP Where Len(PancreasType)>0 and Len(KidneyType)>0 and  TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by Lastname, Firstname" , oConn, 1, 3
%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Lastname</th>
<th>Firstname</th>
<th>Middlename</th>
<th>SSN</th>
<th>TxDate</th>
<th>DonorType</th>
<th>DonorID</th>
<th>DonorName</th>
<th>Proc</th>
<%Do while not objRS1.EOF%>
<tr>
<td><%=objRS1("Lastname") %></td>
<td><%=objRS1("Firstname") %></td>
<td><%=objRS1("MiddleName") %></td>
<td><%=objRS1("SSN") %><%=objRS1("AltSSN") %></td>
<td><%=objRS1("TxDate") %></td>
<td><%=objRS1("KidneyType") %></td>
<td><%=objRS1("KCadaverUNOSID") %></td>
<td></td>
<td><%if InStr(objRS1("KidneyType"),"Left") then response.write "316" else if InStr(objRS1("KidneyType"),"Right") then response.write "317" %></td>
</tr>
<%objRS1.MoveNext
Loop %>
</table>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

elseif Request.Form("txtOrgan")="Pancreas" then
Set objRS1 = Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * From max_adm.listUNOSKP Where (KidneyType='' or KidneyType is null) and  TxDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by Lastname, Firstname" , oConn, 1, 3
%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Lastname</th>
<th>Firstname</th>
<th>Middlename</th>
<th>SSN</th>
<th>TxDate</th>
<th>DonorType</th>
<th>DonorID</th>
<th>DonorName</th>
<th>Proc</th>
<%Do while not objRS1.EOF%>
<tr>
<td><%=objRS1("Lastname") %></td>
<td><%=objRS1("Firstname") %></td>
<td><%=objRS1("MiddleName") %></td>
<td><%=objRS1("SSN") %><%=objRS1("AltSSN") %></td>
<td><%=objRS1("TxDate") %></td>
<td><%=objRS1("PancreasType") %></td>
<td><%=objRS1("PCadaverUNOSID") %></td>
<td></td>
<td></td>
</tr>
<%objRS1.MoveNext
Loop %>
</table>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

end if 
					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>