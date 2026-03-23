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
					Dim objRSHCC
					Dim strSQL
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim objRSMeld

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre Liver Patients with ID Consult Requested as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.qIDTestScheduling"
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next%>
<th>HCC</th>
<th>MELD</th>
<%
Do while not objRS1.EOF
Set objRSHCC = Server.CreateObject("ADODB.Recordset")
strSQL = "Select PrimDx,  SecDx, HCCIncidental, ToxScreening, THCScreen, AlcoholScreen, NicoCotScreen from Workup INNER JOIN PreTxLClinical ON Workup.ReferralID = PreTxLClinical.ReferralID Where PatientID =" &objRS1("PatientID")&" and Status<>'Inactive' ORDER BY HepatologyOnly, ReferralDate DESC   "
objRSHCC.Open strSQL, oConn,1 , 3

Set objRSMeld = Server.CreateObject("ADODB.Recordset")
strSQL = "Select * from ProposedCommitteeConf Where PatientID =" &objRS1("PatientID")&" and Organ='Liver' ORDER BY  CommitteeDate DESC   "
objRSMeld.Open strSQL, oConn,1 , 3
					
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next%>
<td>
<%if not objRSHCC.EOF then %>
<%if Left(objRSHCC("PrimDx"),4)= "4400" or  Left(objRSHCC("PrimDx"),4)="4401" or Left(objRSHCC("PrimDx"),4)="4403" or Left(objRSHCC("SecDx"),4)= "4400" or  Left(objRSHCC("SecDx"),4)="4401" or Left(objRSHCC("SecDx"),4)="4403" or objRSHCC("HCCIncidental") then response.Write "Yes"%>
<%end If %>
&nbsp;</td>
<td>
<%if not objRSMeld.EOF then %>
<%=objRSMeld("MELDScore") %> <i><%=objRSMeld("MELDDate")%></i>
<%end If %>
&nbsp;</td>
<%
objRS1.MoveNext
objRSHCC.Close
Set objRSHCC = Nothing
objRSMeld.Close
Set objRSMeld = Nothing
Response.write "</tr>"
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
